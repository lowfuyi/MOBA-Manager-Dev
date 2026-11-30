extends RefCounted
## Event log (0.12, overnight Q3): every ward event carries the warder's exact spot, and the log flags decisive plays (a fight
## with decisive_kills kills or more, a Cairn falling) so the Action camera reads them instead of guessing. Additive.


func run(check: Callable) -> void:
	var w := World.load_default()
	var meta := w.make_meta("evlog-test")
	var wards := 0
	var ward_ok := true
	var dec_ok := true
	var dec_n := 0
	var missed := 0
	var cairn_ok := true
	var cairn_games := 0
	var chase_ok := true
	var need := int(SimData.params()["decisive_kills"])
	for i in 8:    # 8 games (was 4): after the 0.12.3 draft rule the first four have no fight of 3 kills or more
		var r := MatchRunner.auto(w, w.best_lineup(w.club_ids[i]), w.best_lineup(w.club_ids[(i + 5) % w.club_ids.size()]), meta, 8300 + i, "evlog:%d" % i, 3, {"B": "ai", "R": "ai"})
		var ev: Array = r["sim"]["log"]["ev"]
		var open_f := {}    # fight id -> participants
		var open_k := {}    # fight id -> kills so far
		var flagged := {}
		var counted := {}
		var dec_game := 0
		var cairn_game := false
		for e in ev:
			match String(e[1]):
				"ward":
					wards += 1
					var ok: bool = e.size() > 4 and e[4] is Array and (e[4] as Array).size() == 2
					if ok:
						var x := float(e[4][0])
						var y := float(e[4][1])
						ok = x >= -0.1 and x <= 1.1 and y >= -0.1 and y <= 1.1
					ward_ok = ward_ok and ok
				"fight":    # fights can overlap (a gank inside a teamfight): a kill counts for the open fight its victim is in
					open_f[int(e[2])] = e[4] if e.size() > 4 and e[4] is Array else []
					open_k[int(e[2])] = 0
				"kill":
					var at := -1
					for fid0 in open_f:
						if (open_f[fid0] as Array).has(String(e[3])) and fid0 > at:
							at = fid0
					if at >= 0:
						open_k[at] = int(open_k[at]) + 1
				"fight_end":
					counted[int(e[2])] = int(open_k.get(int(e[2]), 0))
					open_f.erase(int(e[2]))
				"decisive":
					if String(e[2]) == "fight":
						flagged[int(e[3])] = int(e[4])
						dec_n += 1
						dec_game += 1
		for fid in counted:
			var want: bool = int(counted[fid]) >= need
			if want != flagged.has(fid):
				dec_ok = false
				missed += 1
			elif want and int(flagged[fid]) != int(counted[fid]):
				dec_ok = false
		var reason := ""
		for e3 in ev:
			if String(e3[1]) == "end":
				reason = String(e3[3])
		if reason == "cairn":
			cairn_games += 1
			cairn_game = true
			var seen := false
			for e2 in ev:
				if String(e2[1]) == "decisive" and String(e2[2]) == "cairn":
					seen = true
			cairn_ok = cairn_ok and seen
		var pl := ArenaPlayer.build(r, "B")
		var ch := ArenaChase.build(pl, null)
		chase_ok = chase_ok and ch.from_flags == (dec_game > 0 or cairn_game)    # this game's flags (was the running totals)
		for f in pl.fights:
			chase_ok = chase_ok and (int(ch._fight_kills.get(int(f["id"]), 0)) >= ch.decisive_kills) == flagged.has(int(f["id"]))
	check.call(wards > 0 and ward_ok, "event log: %d ward events each carry the warder's exact spot on the map" % wards)
	check.call(dec_n > 0 and dec_ok, "event log: a fight is flagged decisive exactly when it has %d kills or more (%d flagged, %d wrong)" % [need, dec_n, missed])
	check.call(cairn_games > 0 and cairn_ok, "event log: every game won on a Cairn logs it as decisive (%d games)" % cairn_games)
	check.call(chase_ok, "event log: the Action camera takes decisive fights from the log's flags")
