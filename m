Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798845178;
	b=WtcBM0xHpXSYA04VvCKcccwJBbWJEIa05ZFfE2A3qjlqsd6VaVkTnbYrKs9XvC5U46wZ
	 kYsEa4MQ7xjW2l7JBgeXbXCAYzdsrjGDzgQptL588JbNKAtqTUNr/vZakMMJzz4cMWhe+
	 Dmo0sTpoB8IPc9KlAHbHqtIFm4ZozzFh5/rQGChdnLOufoNSY5Yo3hAMK0urAsBqxJaUV
	 Ckf71YOjhVXc+iguLUTu8ymM3yROKQRGxz79bjm+kRBXYOoV7QltKW4uzFp9DkKzNwKCr
	 5fzRsOBtQrFcXvoXrZ3h838GeOnZQvT0HdHfuI+yG4Zr6vKqei6EXzkGtoAjSeLYQuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798845178;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kly0lIchuSAwptHH4mwJeWhrL3kjWDQNEMZIIqaah0w=;
	b=26eMdoWz8p3A+E65b709gGiSMu9F3Bvm+5dqdHoMNnHVnrT5ngGtC7XMEtBypnqAR/aO
	 xZJ62qr+3lFLe4GM7REtDCA/v2MoRKxOOIoTEF9/l383Qdn5IhYh9bGrbkPYE0aEcGngY
	 dZON0P4Dh/euK67s2Nvc8XQBYVl189Wj9Bq9htdgQ2Tve5dh2nDKcstjCsotBs0MTYB5R
	 mthM+YPsVDboEoiVDNzJlJP8mjpGk94ZlQ/QafFaf1KdqjiC2HttxEZh2O6oLJLNJ3PIo
	 OyB/Z/CXeAsLUWYj38cGav4But1jL7CnbblHdi9SHFVtwca29BqnwQL+UMLhNuqty1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lJcTde1I;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF480606A31F
	for <linux-perf-users@vger.kernel.org>; Fri,  1 Jan 2027 23:12:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lJcTde1I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 587721F000C4;
	Fri,  1 Jan 2027 23:12:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798845178;
	bh=kly0lIchuSAwptHH4mwJeWhrL3kjWDQNEMZIIqaah0w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lJcTde1IhKxukCxs2zizwtqKl5I/vd8IiSfZgivaXRtxcoEkHXXU0JUtLLHqNyW0D
	 +2pyCEXAryMwGL55WbhmkEWGNwGq4/SdHUgRk5uVUmdX7eVLsk5sC/EuungBg80sCj
	 BcQ1oryET5i943fY/b4Ug1ZOYkXDKbOwuk3gmUTgLy3agQpHSC4G7ge+dsEuZNX4PX
	 ZyjZYwwqj5TqtfVF8ZrqMN3RMoy+KFGlcfKAWFn8quS3Q/N/C1j1iYTLA7m6/aNYoX
	 fSrduNR/s6+KhsmASLYkJAU10MPRksg81eOKENvhu9a1OoUXG9hc02IJPVJpEOPuYl
	 Ga4t96MTU1bYA==
Message-ID: <sashiko-outbox-295082@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH] perf callchain: Use the call site for x86-64 user
 FP inline lookup
Reply-To: sashiko-reviews@lists.linux.dev
To: "Severin Ludwig" <severinludwig@proton.me>
Cc: =?utf-8?b?bGludXgtcGVyZi11c2Vyc0B2Z2VyLmtlcm5lbC5vcmc=?= <linux-perf-users@vger.kernel.org>
In-Reply-To: <DTLVRlJPc0Rer25hMj2GDP66x2PDYQH4Z8YHTvqQS_QJcNWkk7tWH-NnVM5oGTDh9k0BLqQoDRZK10-KiW6DxsSNzd22mrx7KUOTw7HVi5w=@proton.me>
References: <DTLVRlJPc0Rer25hMj2GDP66x2PDYQH4Z8YHTvqQS_QJcNWkk7tWH-NnVM5oGTDh9k0BLqQoDRZK10-KiW6DxsSNzd22mrx7KUOTw7HVi5w=@proton.me>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 01 Jan 2027 23:12:57 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] perf: append_inlines() unadjusted IP causes CCKEY_ADDRESS
  collisions
- [Low] perf: missing Fixes trailer for 28cb835f7645 in commit message
- [Low] perf: callchain_srcline() fallback and --no-inline skip retaddr
  adjustment
- [Low] perf callchain: converted DWARF frames misclassified as FP
  return PCs
- [Low] perf callchain: user_leaf_idx() uses session e_machine instead
  of thread
--

commit b305df1e815dd32b2f12cdbe3aad5d2e6ae20da1
Author: Severin Ludwig <severinludwig@proton.me>

> perf callchain: Use the call site for x86-64 user FP inline lookup
>
> A return address can point at the first instruction of a different
> inlined function. For example, when first() calls busy() and second()
> immediately follows it, perf script can report second() as the caller.
>
> Adjust the inline lookup address as suggested by Namhyung Kim, but
> only for return PCs following the sampled user IP in an x86-64 frame
> pointer chain. Use the original chain index so that caller-first and
> callee-first traversal agree. Keep the original IP in the cursor and
> avoid looking up an address before the resolved symbol.
>
> In particular, the first instruction of an inlined loop may itself be
> sampled. Subtracting one there attributes the sample to the preceding
> inline function. Leave branch entries and DWARF unwinder PCs alone.
>
> Suggested-by: Namhyung Kim <namhyung@kernel.org>
> Link: https://lore.kernel.org/r/ax8pu90R-gKlIFhX@google.com
> Assisted-by: Codex:gpt-6.3-astra
> Signed-off-by: Severin Ludwig <severinludwig@proton.me>

[Severity: Low]
This fixes the frame pointer return-address inline misattribution introduced
when append_inlines() was wired into add_callchain_ip().  Should this inclu=
de:

  Fixes: 28cb835f7645 ("perf machine: Add inline information to frame point=
er and LBR callchains")

> diff --git a/tools/perf/util/machine.c b/tools/perf/util/machine.c
> index a72701d3f5725..4f21e8aec8583 100644
> --- a/tools/perf/util/machine.c
> +++ b/tools/perf/util/machine.c

[ ... ]

> @@ -2213,6 +2219,9 @@ static int append_inlines(struct callchain_cursor *=
cursor, struct map_symbol *ms
>  		return ret;
> =20
>  	addr =3D map__dso_map_ip(map, ip);
> +	/* Keep the recorded IP, but look up the inline site of the call. */
> +	if (kind =3D=3D CALLCHAIN_RETADDR && addr > sym->start)
> +		addr--;
>  	addr =3D map__rip_2objdump(map, addr);
>  	dso =3D map__dso(map);
> =20
> @@ -2232,7 +2241,7 @@ static int append_inlines(struct callchain_cursor *=
cursor, struct map_symbol *ms
>  		ilist_ms.sym =3D ilist->symbol;
>  		if (first) {
>  			ret =3D callchain_cursor_append(cursor, ip, &ilist_ms,
> -						      branch, flags, nr_loop_iter,
> +						      kind =3D=3D CALLCHAIN_BRANCH, flags, nr_loop_iter,
>  						      iter_cycles, branch_from, ilist->srcline);
>  		} else {
>  			ret =3D callchain_cursor_append(cursor, ip, &ilist_ms, false,

[Severity: Medium]
Can keeping the unadjusted ip in callchain_cursor_append() cause distinct
inlined functions to collide under perf report -g caller,address?

When a return address from inlined first() lands on the first instruction of
inlined second(), append_inlines() resolves first() at addr - 1 but still
stores the unadjusted ip on the cursor node.  A leaf sample taken at that
same instruction of second() also stores ip.  Under CCKEY_ADDRESS,
match_chain() and callchain_list__cmp() in tools/perf/util/callchain.c
compare only DSO and node->ip while ignoring ms.sym and srcline, so both
nodes silently merge and misattribute callees or leaf samples.

[ ... ]

> @@ -2333,13 +2342,13 @@ static int add_callchain_ip(struct thread *thread,
>  	ms.map =3D map__get(al.map);
>  	ms.sym =3D al.sym;
> =20
> -	if (append_inlines(cursor, &ms, ip, branch, flags, nr_loop_iter,
> +	if (append_inlines(cursor, &ms, ip, kind, flags, nr_loop_iter,
>  			   iter_cycles, branch_from) =3D=3D 0)
>  		goto out;
> =20
>  	srcline =3D callchain_srcline(&ms, al.addr);
>  	err =3D callchain_cursor_append(cursor, ip, &ms,
> -				      branch, flags, nr_loop_iter,
> +				      kind =3D=3D CALLCHAIN_BRANCH, flags, nr_loop_iter,
>  				      iter_cycles, branch_from, srcline);
>  out:
>  	addr_location__exit(&al);

[Severity: Low]
Does the callchain_srcline() fallback and --no-inline mode still attribute
caller srclines to the instruction after the call?

When append_inlines() returns non-zero (due to --no-inline or an empty
dso__parse_addr_inlines() result), add_callchain_ip() passes the unadjusted
al.addr to callchain_srcline().  In addition, user_leaf_idx() returns -1
when !symbol_conf.inline_name, and perf script --no-inline --fields +srcline
falls back to map__fprintf_srcline() with the unadjusted node->ip, diverging
from both --inline mode and DWARF unwinding.

[ ... ]

> @@ -2885,6 +2894,26 @@ static u64 get_leaf_frame_caller(struct perf_sampl=
e *sample,
>  		return 0;
>  }
> =20
> +/*
> + * The x86 user frame pointer walker stores regs->ip followed by return
> + * addresses. Locate the leaf in recorded order, independent of display
> + * order. Leave unmarked and deferred callchains alone.
> + */
> +static int user_leaf_idx(struct perf_sample *sample)
> +{
> +	const struct ip_callchain *chain =3D sample->callchain;
> +
> +	if (!symbol_conf.inline_name || !chain || !sample->evsel ||
> +	    evsel__e_machine(sample->evsel, NULL) !=3D EM_X86_64)
> +		return -1;

[Severity: Low]
Should user_leaf_idx() check thread__e_machine(thread, NULL, NULL) instead
of evsel__e_machine(), and also handle EM_386?

perf_session__e_machine() caches the first discovered thread's e_machine in
env->e_machine when HEADER_E_MACHINE is absent (such as in perf top or pipe
mode).  In a mixed 32/64-bit session, visiting a 32-bit compat thread first
latches env->e_machine to EM_386 and disables the call-site adjustment for
all x86-64 threads as well.  32-bit x86 frame-pointer callchains in
perf_callchain_user32() also use the same regs->ip plus return-address
layout.

> +
> +	for (u64 i =3D 0; i < chain->nr; i++) {
> +		if (chain->ips[i] =3D=3D PERF_CONTEXT_USER)
> +			return i + 1;
> +	}
> +	return -1;
> +}

[Severity: Low]
Will this double-decrement DWARF caller PCs in perf.data files produced by
perf inject --convert-callchain?

perf_event__convert_sample_callchain() in tools/perf/builtin-inject.c writes
PERF_CONTEXT_USER followed by the already-unwound DWARF cursor node->ip
values into PERF_SAMPLE_CALLCHAIN, where both libdw and libunwind have
already decremented non-activation caller PCs while leaving signal activati=
on
frames un-decremented.  When that converted file is later analyzed,
user_leaf_idx() classifies those entries as CALLCHAIN_RETADDR, causing
append_inlines() to subtract one again and also decrement signal-interrupted
activation frames.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/DTLVRlJPc0Rer25hMj2=
GDP66x2PDYQH4Z8YHTvqQS_QJcNWkk7tWH-NnVM5oGTDh9k0BLqQoDRZK10-KiW6DxsSNzd22mr=
x7KUOTw7HVi5w=3D@proton.me?part=3D1
