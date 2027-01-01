Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798844414;
	b=BBOVa/Eq95a9vV3ZSVvl+xR6pMOAevu3CyHq93A2DOSCQQLxinHazdm3E1TkxURVNZRl
	 69b5T06QQG7eUoib0maomLKkUiFJFN2nztfyuFGkzX0zuTH7qmxIMY4R8pY71XzG4tesq
	 qTzN7ZHL3oFRALFziQPUUIt+0MIK3bTt5f0E4PBNgNrHSpWyxznGYUiiZSSjeXPbP6NpI
	 HgqNfnguRlkD77Xg4NUweotsuj59NJDB2r7TzPmhDBlOSsZSn7r6IuIdeI5ROQkNzHpMF
	 Abs7vJh2oJ/pq9OVOF1PNwWji8jlXLBYUhuDRc9YUdR7ISlu1ztlvLT2qb44l8gVg7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798844414;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=AXfaWIcmhF7aSs0XzvV+hJ6JtyeYG8fUZwg1Ee0q4qk=;
	b=Axst/sfx9l2aevWdiFOZD/vaJv+ePvlGM16ONsqim/6NXYJE3TsNEoX8JJdF5SXp0Zhb
	 CmGLXk2vZa8jbBRE0z+asrcCBWLlE1igHO8TNpQzjIYtELnWd/SvE5zqSxPc6/ZGsO+fM
	 h9fBpnQgAmlCC+g8/1AHD5GysveoqPzZtfAk4aubETzD119rf1FhO6GXItJjhm90dv0Pt
	 WZSg9Km6rvyw/miRyvFLEc0P4zEE6hmXcLJXNQF06SeRGitsV0Da1Oub151rALu+Py9wZ
	 tpkP9vqFH8H6QMkYn5b/ALjRYVqcDGFblCdhHWNQ/xo9Dwlq51iBsNR0r02+DtWn4SA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=E26j5FbN;
	arc=none smtp.remote-ip=185.70.43.25
Received: from mail-4325.protonmail.ch (mail-4325.protonmail.ch [185.70.43.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92439606A31F
	for <linux-perf-users@vger.kernel.org>; Fri,  1 Jan 2027 23:00:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92439606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=E26j5FbN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1798844409; x=1799103609;
	bh=AXfaWIcmhF7aSs0XzvV+hJ6JtyeYG8fUZwg1Ee0q4qk=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=E26j5FbNEUf+iR+Zg2DTldjf8VzftQVRvzzGBu57x+qFI/evm+s2/aC4eJkSpj/yY
	 p0zVjJsEuCBw3Q8JW2e79ZJvOWgSNuDQrzGsioP9F82lIgCecVbWEjvTTFKsqlDxuI
	 cdYsGzeaXNodbwzx0eS7k8fkDKoZ7UeaJ3/GNfwKraVwzvIB0RxnO8AOeoJTqKzcpO
	 kfW+f35acboenbzSL42FxbBG5pA50QF0O+9qEjpBxAQOwZM+z5v+RPMypSfpSEZb2P
	 5Q3lVGN/aIdeHwWVA1um8jzFD7L3SfzsdQBViG3wyC5gKLlXhp9TtT6rL/x/3JFAsW
	 2sIsAKn9EeJLg==
Date: Fri, 01 Jan 2027 23:00:04 +0000
To: Namhyung Kim <namhyung@kernel.org>, Tabby <nyanpasu256@gmail.com>
From: Severin Ludwig <severinludwig@proton.me>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, "linux-perf-users@vger.kernel.org" <linux-perf-users@vger.kernel.org>
Subject: [RFC PATCH] perf callchain: Use the call site for x86-64 user FP inline lookup
Message-ID: <DTLVRlJPc0Rer25hMj2GDP66x2PDYQH4Z8YHTvqQS_QJcNWkk7tWH-NnVM5oGTDh9k0BLqQoDRZK10-KiW6DxsSNzd22mrx7KUOTw7HVi5w=@proton.me>
Feedback-ID: 237399685:user:proton
X-Pm-Message-ID: 75cbf384ca1b8162ee09278f47bab245d82f63c9
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

A return address can point at the first instruction of a different
inlined function. For example, when first() calls busy() and second()
immediately follows it, perf script can report second() as the caller.

Adjust the inline lookup address as suggested by Namhyung Kim, but
only for return PCs following the sampled user IP in an x86-64 frame
pointer chain. Use the original chain index so that caller-first and
callee-first traversal agree. Keep the original IP in the cursor and
avoid looking up an address before the resolved symbol.

In particular, the first instruction of an inlined loop may itself be
sampled. Subtracting one there attributes the sample to the preceding
inline function. Leave branch entries and DWARF unwinder PCs alone.

Suggested-by: Namhyung Kim <namhyung@kernel.org>
Link: https://lore.kernel.org/r/ax8pu90R-gKlIFhX@google.com
Assisted-by: Codex:gpt-6.3-astra
Signed-off-by: Severin Ludwig <severinludwig@proton.me>
---
Hi Namhyung and Tabby,

I tried the one-byte adjustment Namhyung proposed in the linked thread.
It fixed the caller in my reproducer, but also moved samples at the
first instruction of an inlined loop into the preceding function.

Here are the correct attributions on the same recordings, decoded
with each build (x86-64, GCC 16.2, perf based on 4282ca8931bb).

                                      base    ip - 1    this RFC
  FP caller after a call to busy()    0/57     57/57      57/57
  DWARF caller                       64/64     64/64      64/64
  FP leaf at loop entry            255/255     0/255    255/255

In the leaf case, previous() ends with a nop and active() starts
with the loop target. The samples at 401110 are already at the
right address.

  40110f  nop                 previous()
  401110  sub $0x1,%eax       active()
  401113  jne 401110          active()

Tested perf script and both call graph orders in perf report.
FP and DWARF passed. LBR was skipped.
PIE passed at -O1 and -O2 with GNU addr2line. libdw resolved
these frames only to main in all three builds.

Should the sampled IP and return address distinction live in
the callchain code or in an architecture helper?

Thanks,
Severin

diff --git a/tools/perf/util/machine.c b/tools/perf/util/machine.c
--- a/tools/perf/util/machine.c
+++ b/tools/perf/util/machine.c
@@ -2195,8 +2195,14 @@
 =09u64 cycles;
 };
=20
+enum callchain_ip_kind {
+=09CALLCHAIN_IP,
+=09CALLCHAIN_BRANCH,
+=09CALLCHAIN_RETADDR,
+};
+
 static int append_inlines(struct callchain_cursor *cursor, struct map_symb=
ol *ms, u64 ip,
-=09=09=09bool branch, struct branch_flags *flags, int nr_loop_iter,
+=09=09=09enum callchain_ip_kind kind, struct branch_flags *flags, int nr_l=
oop_iter,
 =09=09=09u64 iter_cycles, u64 branch_from)
 {
 =09struct symbol *sym =3D ms->sym;
@@ -2213,6 +2219,9 @@
 =09=09return ret;
=20
 =09addr =3D map__dso_map_ip(map, ip);
+=09/* Keep the recorded IP, but look up the inline site of the call. */
+=09if (kind =3D=3D CALLCHAIN_RETADDR && addr > sym->start)
+=09=09addr--;
 =09addr =3D map__rip_2objdump(map, addr);
 =09dso =3D map__dso(map);
=20
@@ -2232,7 +2241,7 @@
 =09=09ilist_ms.sym =3D ilist->symbol;
 =09=09if (first) {
 =09=09=09ret =3D callchain_cursor_append(cursor, ip, &ilist_ms,
-=09=09=09=09=09=09      branch, flags, nr_loop_iter,
+=09=09=09=09=09=09      kind =3D=3D CALLCHAIN_BRANCH, flags, nr_loop_iter,
 =09=09=09=09=09=09      iter_cycles, branch_from, ilist->srcline);
 =09=09} else {
 =09=09=09ret =3D callchain_cursor_append(cursor, ip, &ilist_ms, false,
@@ -2254,7 +2263,7 @@
 =09=09=09    struct addr_location *root_al,
 =09=09=09    u8 *cpumode,
 =09=09=09    u64 ip,
-=09=09=09    bool branch,
+=09=09=09    enum callchain_ip_kind kind,
 =09=09=09    struct branch_flags *flags,
 =09=09=09    struct iterations *iter,
 =09=09=09    u64 branch_from,
@@ -2333,13 +2342,13 @@
 =09ms.map =3D map__get(al.map);
 =09ms.sym =3D al.sym;
=20
-=09if (append_inlines(cursor, &ms, ip, branch, flags, nr_loop_iter,
+=09if (append_inlines(cursor, &ms, ip, kind, flags, nr_loop_iter,
 =09=09=09   iter_cycles, branch_from) =3D=3D 0)
 =09=09goto out;
=20
 =09srcline =3D callchain_srcline(&ms, al.addr);
 =09err =3D callchain_cursor_append(cursor, ip, &ms,
-=09=09=09=09      branch, flags, nr_loop_iter,
+=09=09=09=09      kind =3D=3D CALLCHAIN_BRANCH, flags, nr_loop_iter,
 =09=09=09=09      iter_cycles, branch_from, srcline);
 out:
 =09addr_location__exit(&al);
@@ -2450,7 +2459,7 @@
 =09=09for (i =3D 0; i < end + 1; i++) {
 =09=09=09err =3D add_callchain_ip(thread, cursor, parent,
 =09=09=09=09=09       root_al, &cpumode, chain->ips[i],
-=09=09=09=09=09       false, NULL, NULL, branch_from,
+=09=09=09=09=09       CALLCHAIN_IP, NULL, NULL, branch_from,
 =09=09=09=09=09       symbols);
 =09=09=09if (err)
 =09=09=09=09return err;
@@ -2461,7 +2470,7 @@
 =09for (i =3D end; i >=3D 0; i--) {
 =09=09err =3D add_callchain_ip(thread, cursor, parent,
 =09=09=09=09       root_al, &cpumode, chain->ips[i],
-=09=09=09=09       false, NULL, NULL, branch_from,
+=09=09=09=09       CALLCHAIN_IP, NULL, NULL, branch_from,
 =09=09=09=09       symbols);
 =09=09if (err)
 =09=09=09return err;
@@ -2544,7 +2553,7 @@
 =09=09*branch_from =3D entries[0].from;
 =09=09err =3D add_callchain_ip(thread, cursor, parent,
 =09=09=09=09       root_al, &cpumode, ip,
-=09=09=09=09       true, flags, NULL,
+=09=09=09=09       CALLCHAIN_BRANCH, flags, NULL,
 =09=09=09=09       *branch_from, symbols);
 =09=09if (err)
 =09=09=09return err;
@@ -2569,7 +2578,7 @@
 =09=09=09flags =3D &entries[i].flags;
 =09=09=09err =3D add_callchain_ip(thread, cursor, parent,
 =09=09=09=09=09       root_al, &cpumode, ip,
-=09=09=09=09=09       true, flags, NULL,
+=09=09=09=09=09       CALLCHAIN_BRANCH, flags, NULL,
 =09=09=09=09=09       *branch_from, symbols);
 =09=09=09if (err)
 =09=09=09=09return err;
@@ -2584,7 +2593,7 @@
 =09=09flags =3D &entries[i].flags;
 =09=09err =3D add_callchain_ip(thread, cursor, parent,
 =09=09=09=09       root_al, &cpumode, ip,
-=09=09=09=09       true, flags, NULL,
+=09=09=09=09       CALLCHAIN_BRANCH, flags, NULL,
 =09=09=09=09       *branch_from, symbols);
 =09=09if (err)
 =09=09=09return err;
@@ -2604,7 +2613,7 @@
 =09=09*branch_from =3D entries[0].from;
 =09=09err =3D add_callchain_ip(thread, cursor, parent,
 =09=09=09=09root_al, &cpumode, ip,
-=09=09=09=09true, flags, NULL,
+=09=09=09=09CALLCHAIN_BRANCH, flags, NULL,
 =09=09=09=09*branch_from, symbols);
 =09=09if (err)
 =09=09=09return err;
@@ -2869,7 +2878,7 @@
 =09=09if (ip >=3D PERF_CONTEXT_MAX) {
 =09=09=09err =3D add_callchain_ip(thread, cursor, parent,
 =09=09=09=09=09       root_al, cpumode, ip,
-=09=09=09=09=09       false, NULL, NULL, 0, symbols);
+=09=09=09=09=09       CALLCHAIN_IP, NULL, NULL, 0, symbols);
 =09=09=09break;
 =09=09}
 =09}
@@ -2885,6 +2894,26 @@
 =09=09return 0;
 }
=20
+/*
+ * The x86 user frame pointer walker stores regs->ip followed by return
+ * addresses. Locate the leaf in recorded order, independent of display
+ * order. Leave unmarked and deferred callchains alone.
+ */
+static int user_leaf_idx(struct perf_sample *sample)
+{
+=09const struct ip_callchain *chain =3D sample->callchain;
+
+=09if (!symbol_conf.inline_name || !chain || !sample->evsel ||
+=09    evsel__e_machine(sample->evsel, NULL) !=3D EM_X86_64)
+=09=09return -1;
+
+=09for (u64 i =3D 0; i < chain->nr; i++) {
+=09=09if (chain->ips[i] =3D=3D PERF_CONTEXT_USER)
+=09=09=09return i + 1;
+=09}
+=09return -1;
+}
+
 static int thread__resolve_callchain_sample(struct thread *thread,
 =09=09=09=09=09    struct callchain_cursor *cursor,
 =09=09=09=09=09    struct perf_sample *sample,
@@ -2899,7 +2928,7 @@
 =09struct ip_callchain *chain =3D sample->callchain;
 =09int chain_nr =3D 0;
 =09u8 cpumode =3D PERF_RECORD_MISC_USER;
-=09int i, j, err, nr_entries, usr_idx;
+=09int i, j, err, nr_entries, usr_idx, leaf_idx;
 =09int skip_idx =3D -1;
 =09int first_call =3D 0;
 =09u64 leaf_frame_caller;
@@ -2977,13 +3006,13 @@
 =09=09=09err =3D add_callchain_ip(thread, cursor, parent,
 =09=09=09=09=09       root_al,
 =09=09=09=09=09       NULL, be[i].to,
-=09=09=09=09=09       true, &be[i].flags,
+=09=09=09=09=09       CALLCHAIN_BRANCH, &be[i].flags,
 =09=09=09=09=09       NULL, be[i].from, symbols);
=20
 =09=09=09if (!err) {
 =09=09=09=09err =3D add_callchain_ip(thread, cursor, parent, root_al,
 =09=09=09=09=09=09       NULL, be[i].from,
-=09=09=09=09=09=09       true, &be[i].flags,
+=09=09=09=09=09=09       CALLCHAIN_BRANCH, &be[i].flags,
 =09=09=09=09=09=09       &iter[i], 0, symbols);
 =09=09=09}
 =09=09=09if (err =3D=3D -EINVAL)
@@ -3005,8 +3034,10 @@
 =09=09if (err)
 =09=09=09return (err < 0) ? err : 0;
 =09}
+=09leaf_idx =3D user_leaf_idx(sample);
 =09for (i =3D first_call, nr_entries =3D 0;
 =09     i < chain_nr && nr_entries < max_stack; i++) {
+=09=09enum callchain_ip_kind kind =3D CALLCHAIN_IP;
 =09=09u64 ip;
=20
 =09=09if (callchain_param.order =3D=3D ORDER_CALLEE)
@@ -3050,7 +3081,7 @@
=20
 =09=09=09=09err =3D add_callchain_ip(thread, cursor, parent,
 =09=09=09=09=09=09root_al, &cpumode, leaf_frame_caller,
-=09=09=09=09=09=09false, NULL, NULL, 0, symbols);
+=09=09=09=09=09=09CALLCHAIN_IP, NULL, NULL, 0, symbols);
 =09=09=09=09if (err)
 =09=09=09=09=09return (err < 0) ? err : 0;
 =09=09=09=09if (++nr_entries >=3D max_stack)
@@ -3058,9 +3089,13 @@
 =09=09=09}
 =09=09}
=20
+=09=09if (leaf_idx >=3D 0 && j > leaf_idx && cpumode =3D=3D PERF_RECORD_MI=
SC_USER &&
+=09=09    ip < PERF_CONTEXT_MAX && chain->ips[j - 1] < PERF_CONTEXT_MAX)
+=09=09=09kind =3D CALLCHAIN_RETADDR;
+
 =09=09err =3D add_callchain_ip(thread, cursor, parent,
 =09=09=09=09       root_al, &cpumode, ip,
-=09=09=09=09       false, NULL, NULL, 0, symbols);
+=09=09=09=09       kind, NULL, NULL, 0, symbols);
=20
 =09=09if (err)
 =09=09=09return (err < 0) ? err : 0;
@@ -3081,7 +3116,7 @@
 =09if (symbol_conf.hide_unresolved && entry->ms.sym =3D=3D NULL)
 =09=09return 0;
=20
-=09if (append_inlines(cursor, &entry->ms, entry->ip, /*branch=3D*/false, /=
*branch_flags=3D*/NULL,
+=09if (append_inlines(cursor, &entry->ms, entry->ip, CALLCHAIN_IP, /*branc=
h_flags=3D*/NULL,
 =09=09=09   /*nr_loop_iter=3D*/0, /*iter_cycles=3D*/0, /*branch_from=3D*/0=
) =3D=3D 0)
 =09=09return 0;
=20

