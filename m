Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272975;
	b=iX4jUmZNrSpkbRMR5gL0RoLtdNteueNeNfZ07N8Q1LYBZv+/D20ybVMb2xwgl4PG+AAA
	 kO2iXaj28BRKA53AtZ8GQiq9K/L2vtNoPQw3vKxKjwDIXXKdiOgp7R5HW76f1G14mHwm2
	 4cEfgekMvy0wuijZiPVVAklDhJiPKNlTdMLhmpJDObVZ1cedYpnE0ejAMeIVFyyfUQ0nV
	 06IihRzKmbcKr8TDETXp8Hq4lXdpUV7R+ZR/W81J/vK3Gvjla4XX+85c3lkIRCouynyB0
	 MlwM13FB7ZNCwd+XFjgCjnOZS5kJs3j7/MpDJd19O6Mr8oMVvcaF9ogU/SsZWag8otw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272975;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=c2v2yJ43qcV++goZw5OmXV4oBUkge66gkD9MSlPXYhA=;
	b=h607ZryCuf4xd2VSFVP9srZgPphRynpMHTSW8dCk88zfne2bXTubddaJvbcmfvBAZe2k
	 hZ0uhi/Y6DZNKpIU4hd6gyj07lSN+HNSl8KptN8KyrCOnisYbYLsN6FNlwTrkg8zhyuwT
	 /h8xWe5jALwvgerGfV+oI+3a8lBbK5P/m/c22osKs4/VlbBd70PcHV4GmWU5dpXcW6LDL
	 iWGrYHyornuTKWG6Bq8WJFRxxbtwPdO98dxeanz7HQYjaVNHI8Z2LYQ6EYNGZgjeqhy9y
	 Z+vr4OyRuU8qOb/0Peq8AjR6wmMc0rEohE3l4Xpm41JiUkr/S594mHurSCqpYog1bSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ii6W1HEC;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E170D606A682
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 18:29:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E170D606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ii6W1HEC
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-3869accaac2so222074eec.1
        for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 10:29:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797272974; x=1797877774; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c2v2yJ43qcV++goZw5OmXV4oBUkge66gkD9MSlPXYhA=;
        b=ii6W1HECJU5OHX8VTcjRTGhtYiwbMhJqDZzJfeStvCB0bQJbi2nJyTFURrk4gRYcrd
         /6vC9wnWGtkug1Nw5iLAF8aQ5tOKeF21bjTpYRZpFdy5lEJQJVuc5dyG74QyyrCxvjTQ
         rL4tLr0GsZCqHqZ1RxvixwwbjGJW8fF1NYaTXfgncgHZBSU6KagkVu+myZIPz4HRioad
         IeWdX/G9I+TP5EAvCTrIAXwlD5gYuryL4ZWUg1nk9qdN02F6SKBPzHxCu3CgS/e1VRS4
         eBIGvg/pVC4WiEVlW95zk0FbCqNnaOokNQdTsiiNjOdpUYMDZl9+HxhicZpEJgb+VSDI
         SdDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272974; x=1797877774;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c2v2yJ43qcV++goZw5OmXV4oBUkge66gkD9MSlPXYhA=;
        b=H045+9g/FYtyzI/8VwCoUIu5D9N8t4adkW3VNxHcYkDzxtOqU6iVU80cYbon0ZP2JC
         6hqrCA2xPejlMK+6kumw5EqzM1AW6+KdsDQaq/Xt1GnTaYbOMZxpsjpLh74B1oj0xkuf
         m8Au3WooBxrzIS6ddjQd7pSi36X4rVG2y1pZ035MuVbYHBH5Dyjq9MPQASau+9FIGzPX
         NsWgWIP7w3gNnsvZSRRxAet7k5oqyqMGkVTdG75PuI0kyJAeRh1/LFRm7FTViAttU359
         MIIZ4BlV5P4Zw3KW2kq6PZLw3KAHeB3C0NqAEr6OiWS8aKMKohZ95Zkxardv5YFCgdzB
         Uawg==
X-Gm-Message-State: APuU4Z85dY3dnPwQB2kgtjtZF4mG8aQHBpY3U/yrS99qVKUkrqlJYf3k
	58/wET7csEzV0afQL0QlzM04pJzi+KBJaPuR6t0XtsaZ5zMNvfhEQidaRNl8wyPKm6GgLFmt7jO
	T9Lw2+cv0nA==
X-Received: from dyvj18-n2.prod.google.com ([2002:a05:693c:87d2:20b0:387:717e:6b6f])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7301:38a4:b0:386:6c8e:b4f7
 with SMTP id 5a478bee46e88-38a371c8771mr807944eec.12.1797272973717; Mon, 14
 Dec 2026 10:29:33 -0800 (PST)
Date: Mon, 14 Dec 2026 10:29:08 -0800
In-Reply-To: <20261214182919.602130-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214182919.602130-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214182919.602130-5-irogers@google.com>
Subject: [PATCH v13 04/15] perf disasm: Avoid storing cross-DSO symbol
 pointers in ins_operands
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	Alireza Haghdoost <haghdoost@uber.com>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

call__parse(), jump__parse(), symbol__parse_objdump_line(), and the
arch-specific call/jump parsers resolve branch targets via
maps__find_ams(), store the raw target.ms.sym pointer in
ops->target.sym, and immediately release the target map/DSO reference
with addr_map_symbol__exit().

When a target resolves to a symbol in another DSO, nothing keeps that
DSO's symbol table alive for the lifetime of the struct disasm_line.
If that target DSO later has its symbol table shrunk or evicted once
its remaining references drop, later disassembly formatting
(call__scnprintf(), jump__scnprintf()), TUI navigation
(annotate_browser__callq()), or data type annotation
(update_insn_state()) can dereference a freed struct symbol. Taking a
strong dso__get() reference on the target DSO from struct disasm_line
would instead introduce intra-DSO and cross-DSO reference count cycles
that leak unpurged annotations on dsos__purge().

Introduce ins_operands__set_target_sym() to only store ops->target.sym
when the target symbol belongs to the same DSO as the annotated symbol
(which stays pinned while annotated and matches annotate_browser__callq()'s
assumption that target_ms.map == ms->map). For cross-DSO targets, clear
ops->target.sym and copy sym->name into ops->target.name instead, update
jump__scnprintf() and jump__delete() to print and free ops->target.name,
and free locked ops/ins names on lock__parse()'s error path.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 .../perf/util/annotate-arch/annotate-alpha.c  |  2 +-
 .../util/annotate-arch/annotate-loongarch.c   |  4 +-
 tools/perf/util/annotate-arch/annotate-s390.c |  2 +-
 tools/perf/util/disasm.c                      | 61 ++++++++++++++++---
 tools/perf/util/disasm.h                      |  4 ++
 5 files changed, 62 insertions(+), 11 deletions(-)

diff --git a/tools/perf/util/annotate-arch/annotate-alpha.c b/tools/perf/util/annotate-arch/annotate-alpha.c
index ccb13e2338a2..284abf3449c0 100644
--- a/tools/perf/util/annotate-arch/annotate-alpha.c
+++ b/tools/perf/util/annotate-arch/annotate-alpha.c
@@ -89,7 +89,7 @@ static int alpha_call__parse(const struct arch *arch, struct ins_operands *ops,
 	if (maps__find_ams(thread__maps(ms->thread), &target) == 0 &&
 	    map__rip_2objdump(target.ms.map,
 			      map__map_ip(target.ms.map, target.addr)) == ops->target.addr)
-		ops->target.sym = target.ms.sym;
+		ins_operands__set_target_sym(ops, map, target.ms.map, target.ms.sym);
 
 	addr_map_symbol__exit(&target);
 	return 0;
diff --git a/tools/perf/util/annotate-arch/annotate-loongarch.c b/tools/perf/util/annotate-arch/annotate-loongarch.c
index a949b4392dd4..2ccdb0508ae9 100644
--- a/tools/perf/util/annotate-arch/annotate-loongarch.c
+++ b/tools/perf/util/annotate-arch/annotate-loongarch.c
@@ -57,7 +57,7 @@ static int loongarch_call__parse(const struct arch *arch, struct ins_operands *o
 
 	if (maps__find_ams(thread__maps(ms->thread), &target) == 0 &&
 	    map__rip_2objdump(target.ms.map, map__map_ip(target.ms.map, target.addr)) == ops->target.addr)
-		ops->target.sym = target.ms.sym;
+		ins_operands__set_target_sym(ops, map, target.ms.map, target.ms.sym);
 
 	addr_map_symbol__exit(&target);
 	return 0;
@@ -101,7 +101,7 @@ static int loongarch_jump__parse(const struct arch *arch, struct ins_operands *o
 
 	if (maps__find_ams(thread__maps(ms->thread), &target) == 0 &&
 	    map__rip_2objdump(target.ms.map, map__map_ip(target.ms.map, target.addr)) == ops->target.addr)
-		ops->target.sym = target.ms.sym;
+		ins_operands__set_target_sym(ops, map, target.ms.map, target.ms.sym);
 
 	if (!ops->target.outside) {
 		ops->target.offset = target.addr - start;
diff --git a/tools/perf/util/annotate-arch/annotate-s390.c b/tools/perf/util/annotate-arch/annotate-s390.c
index af9cabd0a586..4f706fdbf93b 100644
--- a/tools/perf/util/annotate-arch/annotate-s390.c
+++ b/tools/perf/util/annotate-arch/annotate-s390.c
@@ -52,7 +52,7 @@ static int s390_call__parse(const struct arch *arch, struct ins_operands *ops,
 
 	if (maps__find_ams(thread__maps(ms->thread), &target) == 0 &&
 	    map__rip_2objdump(target.ms.map, map__map_ip(target.ms.map, target.addr)) == ops->target.addr)
-		ops->target.sym = target.ms.sym;
+		ins_operands__set_target_sym(ops, map, target.ms.map, target.ms.sym);
 
 	addr_map_symbol__exit(&target);
 	return 0;
diff --git a/tools/perf/util/disasm.c b/tools/perf/util/disasm.c
index 724e819f9320..16a683c5d95f 100644
--- a/tools/perf/util/disasm.c
+++ b/tools/perf/util/disasm.c
@@ -221,6 +221,40 @@ bool arch__is_arm64(const struct arch *arch)
 	return arch->id.e_machine == EM_AARCH64;
 }
 
+void ins_operands__set_target_sym(struct ins_operands *ops,
+				  struct map *src_map,
+				  struct map *target_map,
+				  struct symbol *sym)
+{
+	if (!sym) {
+		ops->target.sym = NULL;
+		return;
+	}
+
+	if (src_map && target_map && map__dso(src_map) &&
+	    RC_CHK_EQUAL(map__dso(src_map), map__dso(target_map))) {
+		ops->target.sym = sym;
+		return;
+	}
+
+	/*
+	 * Cross-DSO targets must not store a raw struct symbol * (the target
+	 * DSO's symbol table may be shrunk or evicted once target_map is put,
+	 * and taking a strong dso__get() here would create reference cycles).
+	 * Copy the target name instead; formatting and data-type analysis fall
+	 * back to ops->target.name, and TUI navigation only targets src_map.
+	 */
+	ops->target.sym = NULL;
+	if (sym->name) {
+		char *name = strdup(sym->name);
+
+		if (name) {
+			free(ops->target.name);
+			ops->target.name = name;
+		}
+	}
+}
+
 static void ins_ops__delete(struct ins_operands *ops)
 {
 	if (ops == NULL)
@@ -291,7 +325,7 @@ static int call__parse(const struct arch *arch, struct ins_operands *ops, struct
 
 	if (maps__find_ams(thread__maps(ms->thread), &target) == 0 &&
 	    map__rip_2objdump(target.ms.map, map__map_ip(target.ms.map, target.addr)) == ops->target.addr)
-		ops->target.sym = target.ms.sym;
+		ins_operands__set_target_sym(ops, map, target.ms.map, target.ms.sym);
 
 	addr_map_symbol__exit(&target);
 	return 0;
@@ -431,7 +465,7 @@ static int jump__parse(const struct arch *arch, struct ins_operands *ops, struct
 	 */
 	if (maps__find_ams(thread__maps(ms->thread), &target) == 0 &&
 	    map__rip_2objdump(target.ms.map, map__map_ip(target.ms.map, target.addr)) == ops->target.addr)
-		ops->target.sym = target.ms.sym;
+		ins_operands__set_target_sym(ops, map, target.ms.map, target.ms.sym);
 
 	if (!ops->target.outside) {
 		ops->target.offset = target.addr - start;
@@ -451,8 +485,12 @@ int jump__scnprintf(const struct ins *ins, char *bf, size_t size,
 	if (!ops->target.addr || ops->target.offset < 0)
 		return ins__raw_scnprintf(ins, bf, size, ops, max_ins_name);
 
-	if (ops->target.outside && ops->target.sym != NULL)
-		return scnprintf(bf, size, "%-*s %s", max_ins_name, ins->name, ops->target.sym->name);
+	if (ops->target.outside) {
+		const char *name = ops->target.sym ? ops->target.sym->name : ops->target.name;
+
+		if (name != NULL)
+			return scnprintf(bf, size, "%-*s %s", max_ins_name, ins->name, name);
+	}
 
 	c = strchr(ops->raw, ',');
 	c = validate_comma(c, ops);
@@ -476,12 +514,15 @@ int jump__scnprintf(const struct ins *ins, char *bf, size_t size,
 			 ops->target.offset);
 }
 
-void jump__delete(struct ins_operands *ops __maybe_unused)
+void jump__delete(struct ins_operands *ops)
 {
 	/*
 	 * The ops->jump.raw_comment and ops->jump.raw_func_start belong to the
 	 * raw string, don't free them.
 	 */
+	if (ops == NULL)
+		return;
+	zfree(&ops->target.name);
 }
 
 const struct ins_ops jump_ops = {
@@ -545,7 +586,12 @@ static int lock__parse(const struct arch *arch, struct ins_operands *ops, struct
 	return 0;
 
 out_free_ops:
+	if (ops->locked.ins.ops && ops->locked.ins.ops->free)
+		ops->locked.ins.ops->free(ops->locked.ops);
+	else
+		ins_ops__delete(ops->locked.ops);
 	zfree(&ops->locked.ops);
+	zfree(&ops->locked.ins.name);
 	return 0;
 }
 
@@ -1117,7 +1163,8 @@ static int symbol__parse_objdump_line(struct symbol *sym,
 	}
 
 	/* kcore has no symbols, so add the call target symbol */
-	if (dl->ins.ops && ins__is_call(&dl->ins) && !dl->ops.target.sym) {
+	if (dl->ins.ops && ins__is_call(&dl->ins) &&
+	    !dl->ops.target.sym && !dl->ops.target.name) {
 		struct addr_map_symbol target = {
 			.addr = dl->ops.target.addr,
 			.ms = { .map = map__get(map), },
@@ -1125,7 +1172,7 @@ static int symbol__parse_objdump_line(struct symbol *sym,
 
 		if (!maps__find_ams(thread__maps(args->ms->thread), &target) &&
 		    target.ms.sym->start == target.al_addr)
-			dl->ops.target.sym = target.ms.sym;
+			ins_operands__set_target_sym(&dl->ops, map, target.ms.map, target.ms.sym);
 
 		addr_map_symbol__exit(&target);
 	}
diff --git a/tools/perf/util/disasm.h b/tools/perf/util/disasm.h
index 7a1c889f2c50..6e45a716ba30 100644
--- a/tools/perf/util/disasm.h
+++ b/tools/perf/util/disasm.h
@@ -167,6 +167,10 @@ int jump__scnprintf(const struct ins *ins, char *bf, size_t size,
 int mov__scnprintf(const struct ins *ins, char *bf, size_t size,
 		   struct ins_operands *ops, int max_ins_name);
 
+void ins_operands__set_target_sym(struct ins_operands *ops,
+				  struct map *src_map,
+				  struct map *target_map,
+				  struct symbol *sym);
 void jump__delete(struct ins_operands *ops);
 
 int symbol__disassemble(struct symbol *sym, struct annotate_args *args);
-- 
2.56.1.987.g2ec0ab4260-goog

