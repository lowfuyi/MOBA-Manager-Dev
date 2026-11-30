extends RefCounted
## Match Day M1: per-player gold and farm in the v2 log (samples every player_every seconds, read only by the simulation) and
## the ArenaPlayer readers gold_of, cs_of and lane_gold_diff. Display only (A1, R7). The proof that results are unchanged is
## in DECISIONS (2,001 seeded games before and after, compared with the new fields removed).


var finished := false    # run_tests fails the file if a script error stops it before the end


func run(check: Callable) -> void:
	var w := World.load_default()
	var meta := w.make_meta("m1-gold")
	var has_ok := true
	var sum_ok := true
	var sum_n := 0
	var mono_ok := true
	var diff_ok := true
	var growth := 0.0
	for i in 3:
		var r := MatchRunner.auto(w, w.best_lineup(w.club_ids[i]), w.best_lineup(w.club_ids[(i + 4) % 10]), meta, 9100 + i, "m1gold:%d" % i, 3, {"B": "ai", "R": "ai"})
		var lg: Dictionary = r["sim"]["log"]
		var pl := ArenaPlayer.build(r, "B")
		has_ok = has_ok and pl.has_player_gold() and float(lg["player_every"]) == 10.0
		# the five players' samples add up to the team-gold sample taken at the same moment (each rounded: 3 gold of slack)
		var every := float(lg["player_every"])
		var team_every := float(lg["track_every"])
		for side in ["B", "R"]:
			var tg: PackedFloat32Array = lg["gold"][side]
			var n: int = (lg["p_gold"][side + ".top"] as PackedFloat32Array).size()
			for k in n:
				var ti := int(round(float(k) * every / team_every))
				if ti >= tg.size():
					break
				var s := 0.0
				for slot in ["top", "jg", "mid", "bot", "sup"]:
					s += float(lg["p_gold"][side + "." + slot][k])
				sum_n += 1
				sum_ok = sum_ok and absf(s - tg[ti]) <= 3.0
		for key in pl.hero_of:
			var last_g := -1
			var last_f := -1
			var t := 0.0
			while t <= pl.end_t:
				var g := pl.gold_of(String(key), t)
				var f := pl.cs_of(String(key), t)
				mono_ok = mono_ok and g >= last_g and f >= last_f and f <= g
				last_g = g
				last_f = f
				t += 7.0
		for slot in ["top", "jg", "mid", "bot", "sup"]:
			var t2 := pl.end_t * 0.5
			var d := pl.lane_gold_diff(slot, t2)
			diff_ok = diff_ok and d == pl.gold_of("B." + slot, t2) - pl.gold_of("R." + slot, t2) and pl.lane_gold_diff(slot, t2, "R") == -d
		var full := JSON.stringify(lg).length()
		var lg2 := lg.duplicate()
		lg2.erase("p_gold")
		lg2.erase("p_farm")
		lg2.erase("player_every")
		growth = maxf(growth, float(full) / float(JSON.stringify(lg2).length()) - 1.0)
	check.call(has_ok, "m1: the v2 log carries per-player gold and farm every 10 s")
	check.call(sum_ok and sum_n > 0, "m1: the five players' gold adds up to the team's gold at each sample (%d samples)" % sum_n)
	check.call(mono_ok, "m1: gold_of and cs_of never fall, and farm is part of gold")
	check.call(diff_ok, "m1: lane_gold_diff is mine minus theirs in the same lane, and flips with the side")
	check.call(growth <= 0.20, "m1: the log grows by %.1f%% (limit 20%%)" % (growth * 100.0))
	# a log from before 0.12.3 (no per-player fields): no gold arrows, readers return 0
	var r0 := MatchRunner.auto(w, w.best_lineup(w.club_ids[0]), w.best_lineup(w.club_ids[5]), meta, 9200, "m1old", 3, {"B": "ai", "R": "ai"})
	var lg0: Dictionary = r0["sim"]["log"]
	lg0.erase("p_gold")
	lg0.erase("p_farm")
	lg0.erase("player_every")
	var pl0 := ArenaPlayer.build(r0, "B")
	check.call(not pl0.has_player_gold() and pl0.gold_of("B.mid", 300.0) == 0 and pl0.cs_of("B.mid", 300.0) == 0, "m1: an older log without the fields shows no per-player gold")
	finished = true
