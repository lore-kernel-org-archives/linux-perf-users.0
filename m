Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797194990;
	b=gHcA1kPaiaEXYiqS5BZ3cHsJN2ygtfhARxrTPx7Sr/mz4+XjEFSg21g/OcPQMxoWOR4Y
	 cVNlo9sF0hoRKd/hpiCpj5jlCjMEbK+/CXIEFnxcPy6uF+r8uezpzVXTpRas/3d3uU3lI
	 rauNTYrESOYZsQ9uzVvJUC5bhIpZdXVxRq/PY17JLPBRKSNs6gfo+5uDLSWljGG3SrC/+
	 q1uOFNEXIMGR/g0e1o99i5yEXmwqv+9rqR2OlKoCyn3W6R4SwbVuCZ4Nnk3yhJfmmQKGT
	 rd7IR96YU0dPnOsj+FDz9LpmWkAAp5zg0nHbde/rOBZDuvrPutv3Va2FHdDZiY72cOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797194990;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rJRiUjxzZdnFkxEYdDEmewGc+spZED7xQSKL44p/d+w=;
	b=kA8MKCofvUqi9kpIUAD3mVvdLBPrsP4uWo/UqtMRMaAMTVNLJ3WSt3Y4NS4x7cDRE26O
	 gCRisAD+kwpcxUyB6sIqpkCmpnQKgnMq1VoSah4AybzsvdFPssLnGW4cv7RgFgMrdfvH6
	 u6PGZeyhu7nSwl1akIF1kEI86hidcS0zepiXB6NvgOI7prWR5uVpUTDCvcaeA11I959sw
	 SgKn8QJ0umON9KwN+lXE4S/UQgkZ3gFVj8rt77/e3H5s5w3Hg8HxBg2YFwoeScYbsu+4u
	 BeFB43DDs2UjBSu7589lrDUSB2yPkW2uDln1us30ibLzYu5UUbWoT3fBC8Rw+MbxLpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZOEE9jrf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD337606A31D
	for <linux-perf-users@vger.kernel.org>; Sun, 13 Dec 2026 20:49:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZOEE9jrf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 457271F00936;
	Sun, 13 Dec 2026 20:49:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797194990;
	bh=rJRiUjxzZdnFkxEYdDEmewGc+spZED7xQSKL44p/d+w=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=ZOEE9jrfaxbwpyMRM9P3RHHUjQopNATG64WCVzkQptyWDIaIU1PehWlvhRCHSwd1A
	 H4mAmd8Wz8Z9hNoOcxy4WksbdAj/O36rIcCgs8IrF6gFm4N4U5+3OJ0xdk17djnE9C
	 11W+SYjP2ihWKjBDl5uKpSA+7zQB8yYhkikvYnUQH4vncn3uf/5dqLxLHp7UX1T9+w
	 IEYur9fBRtxVj/gptwQ+c2+ND9GumSmXoI4bqvtlzBYjBZSLE9K1ER5fI9lJ8YDMyY
	 hb1hFv6CKkgm8ospdeCFVzJ7o//7m//CUycKF7x/JxKxagZzzV8wkgYaHiIwXXrBNz
	 FA3HGrwaWerPw==
Message-ID: <sashiko-outbox-267247@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 4/8] perf annotate-data: Split three operand x86
 instructions on their last operand
Reply-To: sashiko-reviews@lists.linux.dev
To: "Arnaldo Carvalho de Melo" <acme@kernel.org>, linux-perf-users@vger.kernel.org
In-Reply-To: <20261213203354.18620-5-acme@kernel.org>
References: <20261213203354.18620-1-acme@kernel.org>
 <20261213203354.18620-5-acme@kernel.org>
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
Date: Sun, 13 Dec 2026 20:49:49 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] perf annotate: extract_op_location_x86() misses %gs:offset in
  multi-op source
- [Medium] perf annotate: check_multi_regs() counts registers past
  memory operand
- [Medium] perf annotate: mov__scnprintf() drops source operands on
  RIP-relative insns
- [Medium] perf annotate: NULL dereference in mov__parse() on unbalanced
  parentheses
- [Low] perf annotate: commit message inaccurately claims target slot
  counts stores
--

commit 60a97c3e8d739cb7ac5e818be3ea4093344229cc
Author: Arnaldo Carvalho de Melo <acme@kernel.org>

perf annotate-data: Split three operand x86 instructions on their last oper=
and

This commit updates mov__parse() to re-split instructions with three or more
operands on the last operand separator so all sources stay in the source sl=
ot,
teaches x86 extract_reg_offset() to skip to the memory operand among those
sources, and adds a unit test for operand parsing.

> mov__parse() splits the operand list on the first separator, i.e. it
> assumes the two operand "source, target" form, so with three operands,
> as in "imul $0x3e8,0x8(%rdx),%rax", the memory operand (a source) lands
> in the target slot and its access is counted as a store.

[Severity: Low]
Is this description (and the similar comment in mov__parse()) accurate
about counting the access as a store?

__hist_entry__get_data_type() handles source and target memory operands
identically without distinguishing loads from stores.  For imul, putting
the memory operand in the target slot instead left dst->mem_ref set and
dst->reg1 holding %rdx rather than %rax in update_insn_state_x86(),
preventing pointer-type invalidation on the destination register.

> diff --git a/tools/perf/util/annotate-arch/annotate-x86.c b/tools/perf/ut=
il/annotate-arch/annotate-x86.c
> index 37554c04a798f..e49823d215916 100644
> --- a/tools/perf/util/annotate-arch/annotate-x86.c
> +++ b/tools/perf/util/annotate-arch/annotate-x86.c
[ ... ]
> @@ -902,6 +930,9 @@ static int extract_reg_offset(const struct arch *arch=
, const char *str,
>  	if (arch->objdump.register_char =3D=3D 0)
>  		return -1;
> =20
> +	/* With three or more operands the memory operand is not the first. */
> +	str =3D skip_to_memory_operand(str);

[Severity: Medium]
Can extract_op_location_x86() still find a direct %gs:offset per-CPU
operand when it is not the first source?

For an instruction like imul $0x3e8,%gs:0x1234,%rax, mov__parse() now
puts "$0x3e8,%gs:0x1234" in ops->source.raw.  Because there is no '(',
extract_op_location_x86() does not call extract_reg_offset(), and its
fallback only checks for "%gs:" at the start of op_str:

tools/perf/util/annotate-arch/annotate-x86.c:extract_op_location_x86() {
	...
	if (!strncmp(op_str, "%gs:", 4)) {
		op_loc->segment =3D INSN_SEG_X86_GS;
	...
}

As a result, op_loc->segment stays INSN_SEG_NONE and
__hist_entry__get_data_type() skips the operand instead of resolving the
per-CPU variable as it did before this patch.

> diff --git a/tools/perf/util/disasm.c b/tools/perf/util/disasm.c
> index 724e819f93201..3089fc575df41 100644
> --- a/tools/perf/util/disasm.c
> +++ b/tools/perf/util/disasm.c
[ ... ]
> @@ -664,6 +683,43 @@ static int mov__parse(const struct arch *arch, struc=
t ins_operands *ops,
> =20
>  	ops->target.multi_regs =3D check_multi_regs(arch, ops->target.raw);
> =20
> +	/*
> +	 * AT&T lists sources before the destination, so with three or more
> +	 * operands a read-only memory operand lands in the target slot and is
> +	 * taken as a store: re-split keeping every source in the source slot.
> +	 */
> +	if (last_operand_separator(ops->target.raw) !=3D NULL) {
> +		size_t len =3D strlen(ops->source.raw) + strlen(ops->target.raw) + 2;
> +		char *sep, *src, *tgt, *raw;
> +
> +		raw =3D malloc(len);
> +		if (raw =3D=3D NULL)
> +			goto out_free_target;
> +
> +		scnprintf(raw, len, "%s,%s", ops->source.raw, ops->target.raw);
> +
> +		sep =3D last_operand_separator(raw);
> +		*sep =3D '\0';

[Severity: Medium]
Can sep be NULL here if ops->source.raw has unbalanced opening
parentheses?

The initial split in mov__parse() matches only the first ')' followed by
',' without tracking nesting depth, so an input like "((a),b,c" splits
into ops->source.raw =3D "((a)" and ops->target.raw =3D "b,c".  On
ops->target.raw, last_operand_separator() starts at depth 0 and finds
the comma, but on the reconstructed raw string it enters ",b,c" at depth
1, skips all remaining commas, and returns NULL, causing a NULL pointer
dereference at *sep =3D '\0'.  This is reachable through
symbol__disassemble_objdump() with interleaved source lines (-S).

[ ... ]
> +		ops->source.raw =3D src;
> +		ops->target.raw =3D tgt;
> +		ops->source.multi_regs =3D check_multi_regs(arch, ops->source.raw);
> +		ops->target.multi_regs =3D check_multi_regs(arch, ops->target.raw);

[Severity: Medium]
Can check_multi_regs() falsely return true when a memory source operand
is followed by another register source operand?

check_multi_regs() advances to the first '(' and then counts every '%'
until NUL without stopping at the closing ')'.  For three-operand AVX
instructions mapped to mov_ops such as vaddsd 0x8(%rdx),%xmm1,%xmm0,
ops->source.raw is now "0x8(%rdx),%xmm1", so check_multi_regs() counts
both %rdx and %xmm1 and sets ops->source.multi_regs to true, causing
extract_reg_offset() and annotate-data to treat the single-register
memory access as a two-register SIB addressing mode.

> +	}
> +
>  	if (comment =3D=3D NULL)
>  		return 0;

[Severity: Medium]
Does combining multiple source operands into ops->source.raw cause
mov__scnprintf() to drop sibling source operands on RIP-relative
instructions with symbol comments?

After re-splitting vaddsd 0x1234(%rip),%xmm1,%xmm0 # 405000 <foo>,
ops->source.raw is "0x1234(%rip),%xmm1".  comment__symbol() matches
"(%rip)" anywhere in that string and sets ops->source.name to "foo",
and mov__scnprintf() then prints ops->source.name in place of the whole
ops->source.raw, rendering "vaddsd foo,%xmm0" and dropping %xmm1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213203354.1862=
0-1-acme@kernel.org?part=3D4
