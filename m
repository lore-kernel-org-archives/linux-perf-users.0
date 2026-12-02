Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796216396;
	b=j3b8Xr6oPFxZ+dFzdLxot/+0l4871oS+Y64FwB1ydFGQ1w06HiHZ1flq3Xbvj2KZpOQ1
	 QXkPSaXRinTarkfNdrv19tXfDX+Z95cp0BmsYxHV+96a/R7JPGy0aWKFEBBaYWoRAvPZl
	 acrphBBsoNtTayZ0gcfTqzVFWOn2MWpDmEQDKkeXnG7ifPetdMQR8KTLxeVY/yDLDntzm
	 GfPR8Onx8Zv3PKEsfgXsXFQ8ikr0uh3v87noz2wrkgvx+OewC+UYt/VWJl8Ekt511aABy
	 c8duU6C4RnDS5h34tgdlmJpQzLKJjbt9l1dQnAD1nVwuM9Qyz8p2Q3AUzOHGS1qZirA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796216396;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=a2dYxD1pJq8NTXdXCs1QYg4pkWVpm30xojbzsp2X5Xo=;
	b=Z5f26iPSCVUg4V/nVZqw4zrCzmCVVGosN1ko4NMa/ET1q21VovJti+UJJTAs5bWPbpaf
	 xXgG4IfrB5Z4u37PsCkpSwsSofiIw5hQuA37jxX4bmiBT6b76u+1qx+TAIuJvGJmjNsMx
	 Od8Qya7Pu9YCmZBIFNWjmRB4BsNpIO1DCpv94zVD/k53xnejCqNQm3Jz30rfwY37u+Vnh
	 HY433a+T5fl1gKXps5T1oPn0eW0QdpJplrOG/+qoVfn1SKe/Db48RCNCdJXgADQIOcxyK
	 vaNV+ay87OCiHZthElSS7P+qYCg6d7kulYYN7bj1S/Rzhnl2dB3TYNvTwc57DZeNSqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H7SiKrYf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D190606A31A
	for <linux-perf-users@vger.kernel.org>; Wed,  2 Dec 2026 12:59:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H7SiKrYf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E4C1A1F000C1;
	Wed,  2 Dec 2026 12:59:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796216396;
	bh=a2dYxD1pJq8NTXdXCs1QYg4pkWVpm30xojbzsp2X5Xo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=H7SiKrYfjtoYu/21jm0L96IGVkvZ7Fu/97Pp5c2duA+sYo8+NgQ5nRNytXRNkhTpg
	 AJVxCB8HWvpaPx9IJn0MzfcFXza+KA1FOLSAmdK2ZE3Ka7rqKSsvNNPZW4Fwzi5KgU
	 osHUkP6SkJjadRVGOw4mNXo3aFg5mdqmRt8ZKRInFctH+HWrE8+dSyx3WfD0y+GzMF
	 XHad7kBxsZcqc7/O7yH37ioSO3I3/gPabdlBwoFXBW1Gc9W/WPBI9W8ihzH++THUPw
	 objWenV+yWHqll0WCk6wWxcZwlfH9cIeGDfM7IdzxdOVPXULG5bR+OcDJUnkkDUi3D
	 CxkZ3sBKVpWmQ==
Message-ID: <sashiko-outbox-245830@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH V2 2/2] perf disasm powerpc: handle Power10 prefixed
 instruction continuation lines
Reply-To: sashiko-reviews@lists.linux.dev
To: "Athira Rajeev" <atrajeev@linux.ibm.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261202124337.10434-2-atrajeev@linux.ibm.com>
References: <20261202124337.10434-1-atrajeev@linux.ibm.com>
 <20261202124337.10434-2-atrajeev@linux.ibm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 12:59:55 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] perf disasm powerpc: out-of-bounds read in
  disasm_line__parse_powerpc()
- [Medium] perf annotate powerpc: check_ppc_insn() misclassifies Power10
  continuation lines
- [Low] perf annotate powerpc: missing stdlib.h for free() and unchecked
  strdup() in check_ppc_insn()
- [Low] perf disasm powerpc: missing Fixes: trailer on bug-fix commit
--

commit 71958fae4473f320e48604fe9bb71c4d558f1d24
Author: Athira Rajeev <atrajeev@linux.ibm.com>

> perf disasm powerpc: handle Power10 prefixed instruction continuation lin=
es
>
> Power10 introduces prefixed instructions that are 8 bytes wide.  objdump
> emits these as two lines: the first carries both the raw bytes and the
> mnemonic, while the second carries only the raw bytes of the second word
> with no mnemonic:
>
>   1020900c:  0b 00 10 06  pla  r31,757280  # 102c1e2c <func>
>   10209010:  20 8e e0 3b
>
> disasm_line__parse_powerpc() calls disasm_line__parse() on the mnemonic
> portion of the line.  disasm_line__parse() returns -1 when the name
> string is empty, which causes disasm_line__new() to return NULL, which
> causes symbol__parse_objdump_line() to return -1, which immediately
> breaks the objdump output parsing loop in symbol__disassemble_objdump().
>
> The result is that annotation of any function containing a prefixed
> instruction stops at the continuation word and all subsequent
> instructions in the function are lost.
>
> Fix this by treating an empty mnemonic as a valid case in
> disasm_line__parse_powerpc(): skip the call to disasm_line__parse() and
> set the instruction name to an empty heap-allocated string instead,
> allowing parsing to continue to the next line.
>
> Also point the operands at the (empty) end of the line, since
> disasm_line__parse() is what normally sets them and the instruction
> printing callbacks print them with "%s".
>
> check_ppc_insn() names raw instructions from their opcode when the name
> is empty, and so replaces the empty string allocated above.  Free it
> first, to not leak it.
>
> Reported-by: Narendra Nalli <narnalli@in.ibm.com>
> Reported-by: Vijay Puliyala <vpuliyal@in.ibm.com>
> Signed-off-by: Athira Rajeev <atrajeev@linux.ibm.com>

[Severity: Low]
Should this bug fix include a Fixes: trailer for the commit that started
propagating the disasm_line__parse() error on empty continuation lines:

  Fixes: 4c3f09e35ca9 ("perf annotate: Return errors from disasm_line__pars=
e_powerpc()")

> diff --git a/tools/perf/util/annotate-arch/annotate-powerpc.c b/tools/per=
f/util/annotate-arch/annotate-powerpc.c
> index 00b93296fc945..896c74a349f06 100644
> --- a/tools/perf/util/annotate-arch/annotate-powerpc.c
> +++ b/tools/perf/util/annotate-arch/annotate-powerpc.c
> @@ -300,6 +300,7 @@ const struct ins_ops *check_ppc_insn(struct disasm_li=
ne *dl)
>  		 */
>  		if (!strlen(dl->ins.name)) {
>  			sprintf(name_insn, "%d", opcode);
> +			free((void *)dl->ins.name);
>  			dl->ins.name =3D strdup(name_insn);
>  		}
>  		return &load_store_ops;
> @@ -307,8 +308,10 @@ const struct ins_ops *check_ppc_insn(struct disasm_l=
ine *dl)
>  		/* Check for memory instructions with opcode 31 */
>  		ret =3D bsearch(&mem_insns_31_opcode, ins_array, ARRAY_SIZE(ins_array)=
, sizeof(ins_array[0]), cmp_offset);
>  		if (ret) {
> -			if (!strlen(dl->ins.name))
> +			if (!strlen(dl->ins.name)) {
> +				free((void *)dl->ins.name);
>  				dl->ins.name =3D strdup(ret->name);
> +			}
>  			return &load_store_ops;
>  		} else {
>  			mem_insns_31_opcode.value =3D PPC_22_30(raw_insn);

[Severity: Medium]
Does check_ppc_insn() misclassify Power10 prefixed continuation lines as
standalone instructions and overwrite their empty dl->ins.name?

After disasm_line__parse_powerpc() sets dl->ins.name =3D strdup("") and par=
ses
the 32-bit suffix word into dl->raw.raw_insn, disasm_line__new() calls
disasm_line__init_ins() -> check_ppc_insn(dl).  Because check_ppc_insn()
cannot tell an objdump continuation line apart from a raw binary instruction
in symbol__disassemble_raw(), any suffix word whose primary opcode is 32..63
(such as pld or pstd) has its empty dl->ins.name replaced with the decimal
opcode string and gets load_store_ops attached.  Suffix words matching
opcode 31 or arithmetic_two_ops (such as the pla example in the commit
message, whose suffix word 0x3be08e20 has primary opcode 14 for addi) also
get load_store_ops or arithmetic_ops attached, which corrupts both the
rendered annotation output and update_insn_state_powerpc() register trackin=
g.

[Severity: Low]
Does annotate-powerpc.c need to include <stdlib.h> for free() and check the
strdup() return values here?

Perf builds against both glibc and musl, and annotate-powerpc.c only includ=
es
<string.h> at the top of the file without <stdlib.h>.  Also, if strdup()
returns NULL after dl->ins.name is freed, later callers such as
annotation__max_ins_name() and annotate_data_stat() pass dl->ins.name to
strlen() or strcmp() without a NULL check.

> diff --git a/tools/perf/util/disasm.c b/tools/perf/util/disasm.c
> index ac69ce93b0486..233683513699e 100644
> --- a/tools/perf/util/disasm.c
> +++ b/tools/perf/util/disasm.c
> @@ -901,16 +901,28 @@ static int disasm_line__parse_powerpc(struct disasm=
_line *dl, struct annotate_ar
>  	if (name_raw_insn[0] =3D=3D '\0')
>  		return -1;
> =20
> -	if (disasm) {
> +	if (disasm && name[0] !=3D '\0') {
>  		ret =3D disasm_line__parse(name, namep, rawp);
>  	} else {
>  		/*
>  		 * The name is freed in disasm_line__free() and may be replaced
>  		 * by check_ppc_insn(), so it must be heap allocated.
> +		 *
> +		 * Power10 prefixed instructions are 8 bytes and objdump emits
> +		 * the second word on its own line with raw bytes but no
> +		 * mnemonic, e.g.:
> +		 *   1020900c:  0b 00 10 06  pla  r31,757280
> +		 *   10209010:  20 8e e0 3b
> +		 *
> +		 * Treat a missing mnemonic as an empty instruction name with
> +		 * empty operands rather than a parse failure, so that parsing
> +		 * continues past it.
>  		 */
>  		*namep =3D strdup("");
>  		if (*namep =3D=3D NULL)
>  			return -1;
> +		if (disasm)
> +			*rawp =3D name;	/* the '\0' at the end of dl->al.line */
>  	}
> =20
>  	tmp_raw_insn =3D strndup(name_raw_insn, 11);

[Severity: Medium]
Can evaluating name[0] and storing *rawp =3D name read and point past the e=
nd
of dl->al.line when the input line is shorter than RAW_BYTES (11)?

At the top of disasm_line__parse_powerpc():

tools/perf/util/disasm.c:disasm_line__parse_powerpc() {
	char *tmp_raw_insn, *name_raw_insn =3D skip_spaces(line);
	char *name =3D skip_spaces(name_raw_insn + RAW_BYTES);

dl->al.line is allocated with strdup(args->line).  In
symbol__disassemble_raw() and symbol__disassemble_capstone_powerpc()
(disasm =3D=3D 0), args->line is formatted with sprintf(args->line, "%x",
line[i]), which is at most 8 hex characters, so skip_spaces(name_raw_insn +
RAW_BYTES) reads past the heap buffer on every instruction.

When disasm =3D=3D 1, symbol__disassemble() tries LLVM and Capstone before
objdump, and neither emits an 11-byte raw hex prefix in args->line.  For a
short instruction line such as "blr" where strlen(name_raw_insn) < RAW_BYTE=
S,
name_raw_insn + RAW_BYTES points past the end of dl->al.line, and if that
out-of-bounds byte happens to be '\0' (or for an 11-character line where
name[0] =3D=3D '\0'), this new else branch accepts the line as a continuati=
on
line instead of failing and falling back to objdump, and stores the
out-of-bounds pointer in *rawp.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202124337.1043=
4-1-atrajeev@linux.ibm.com?part=3D2
