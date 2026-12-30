Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798608796;
	b=jHy9H/9KhYbmrTlbkRRdw4WOPRSjdD1uOmfFg09nbxWh2LDsTH1pcSpl7XSVUHtQjSKf
	 dJAhCRQYpahTP+AHemUysxV5sFa4TDdUzb48lmriBzrdNkq4y51Jmn/ewi2nKgvOSP7SN
	 pR+lxmGEXPjfz0/CjBCdIsSUPhEmlUwUDrxF6LTQVoZW+uE8QT1sUhOK+lfdTu3iZgJoi
	 WzRU0KL33As3bWiTe4gfeBIcSdumtMDXIy6O3IE3hoZWcS7yEmSBF/cQzN59jghZf4aFr
	 Mg9oZ93cUBVzkMQtScLsu1KERu5UFJJZMATrOldhcogYdez27d9v7X91Xqh3uy6CPpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798608796;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xqGu+PWnCUG+XAlY4DVS8PrvrVlxi/GGleLmWie9GX0=;
	b=uJgP+wdoOjvZi8amb16bQnAy/YVl4tm+nvU9vBAYD1xf6OG9yPJHqtcuHvp06ujXvqpX
	 ro031zBNUXhp64U+mUlNay0xMreqtNQlwR/1MuBgJoBPd03Nv3l2rsy6w2AehNg0kjA0Z
	 8VH4wXls11HwivlintAZPETm1qpryFNcrYzh8ZZf3mtSmTsuN+54AErUJ+rYFNikcr1ot
	 F6P+u9XlRUk6jBQtERcLzbnZfMWaoIZY51HtPZohAGIhxz5KAHJyKIZZ32KFRML3uA5/c
	 WBxcCogN/o/EpeyUYy+8bfalx0JEAYO44tZdQyWnb/56LnuEyeiqEDX3cKFa9aiWPUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BIgZPLzj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 680D1606A31F
	for <linux-perf-users@vger.kernel.org>; Wed, 30 Dec 2026 05:33:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BIgZPLzj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D86451F000D9;
	Wed, 30 Dec 2026 05:33:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798608796;
	bh=xqGu+PWnCUG+XAlY4DVS8PrvrVlxi/GGleLmWie9GX0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BIgZPLzjQcQw/eqDCBiuqeaixub97LPL+wBRw6d8HK/B7PyW2Oe9cU2TAUZs89qXC
	 lXS2dX9Y9Z7sqqsgAJVM79Iq4N8o+QDsUapMIzrn9I0qzKvWJzACBIqAFCs0/kVx5w
	 5JbrNcgeQunuV0KwWuuFp2mpsDp9Nfe2ChZ4NXaee7LeQzkzqPQJJxHH0Jz6Mo2Kjq
	 C8zxzxWmmXm4cjA8sTz6bA1GaIh89+6ympMwyTV/48Btyu0cRkIb1nBalBcOFyXJew
	 NjfQ32TIW15XEE0BCeSIFW6atwacCj+9bqfo4/V7uVTl4TjCCSaPZinfPgh0MRz/vH
	 SFR4lXEUCZCqg==
Message-ID: <sashiko-outbox-292317@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [BUG] perf arm-spe: out-of-bounds reads on unvalidated ARM SPE
 metadata in perf.data
Reply-To: sashiko-reviews@lists.linux.dev
To: "Junzhe Yu" <junzheyu1@gmail.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261230052132.1255-1-junzheyu1@gmail.com>
References: <20261230052132.1255-1-junzheyu1@gmail.com>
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
Date: Wed, 30 Dec 2026 05:33:15 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] perf arm-spe: missing mandatory Signed-off-by trailer in commit
  message
- [Medium] perf arm-spe: arm_spe__alloc_metadata() failure leaves ver=3D1,
  NULL deref
- [Medium] perf arm-spe: per_cpu_sz check rejects older 6-word v2
  perf.data files
- [Low] perf arm-spe: missing Fixes trailer and inaccurate commit
  message claim
- [Low] perf arm-spe: hdr_sz lower bound allows per-CPU metadata to
  alias header
- [Low] perf arm-spe: arm_spe__alloc_metadata() narrows u64 fields
  before checks
--

commit 8fcd753b672b4744369398b795f1a54395e522db
Author: Junzhe Yu <junzheyu1@gmail.com>

> perf arm-spe: out-of-bounds reads on unvalidated ARM SPE metadata in perf=
.data
>
> Hello,
>
> perf report crashes on crafted perf.data files that carry an ARM SPE
> PERF_RECORD_AUXTRACE_INFO record with a malformed metadata blob. There
> are two distinct memory-safety issues in
> arm_spe__alloc_metadata() (tools/perf/util/arm-spe.c), and one more
> directly downstream of it; all need nothing but read access to the
> file.
>
> 1. Short metadata blob. The caller only enforces
>
>      header.size >=3D sizeof(perf_record_auxtrace_info) +
>                     ARM_SPE_AUXTRACE_V1_PRIV_SIZE          /* 16 */
>
>    but the v2 parse path then unconditionally reads the four header
>    words ptr[0..3] (32 bytes). A metadata blob of 24 bytes (the only
>    size in 17..31 that survives the 8-byte event alignment check in
>    perf_session__process_event()) makes the read of
>    ptr[ARM_SPE_CPUS_NUM] land 8 bytes past the blob. Placing that
>    event at the very end of the data section puts the load beyond the
>    end of the data-section mapping: SIGBUS in arm_spe__alloc_metadata
>    (arm-spe.c:1607).
>
>   ERROR: AddressSanitizer: BUS on unknown address (pc 0x57e7a0474ae2 bp 0=
x7ffcd74fb060 sp 0x7ffcd74fae20 T0)
>   The signal is caused by a READ memory access.
>   Hint: this fault was caused by a dereference of a high value address (s=
ee register values below).  Disassemble the provided pc to learn which regi=
ster was used.
>       #0 0x57e7a0474ae2 in arm_spe__alloc_metadata util/arm-spe.c:1607
>       #1 0x57e7a0474ae2 in arm_spe_process_auxtrace_info util/arm-spe.c:1=
965
>       #2 0x57e7a03aaa62 in perf_event__process_auxtrace_info util/auxtrac=
e.c:1421
>       #3 0x57e7a016904a in perf_session__process_user_event util/session.=
c:2430
>       #4 0x57e7a0172618 in perf_session__process_event util/session.c:3063
>
> 2. Unvalidated hdr_sz. ptr[ARM_SPE_HEADER_SIZE] is used both as a
>    u64-word offset (ptr +=3D hdr_sz) and in an unsigned subtraction
>    (metadata_size - hdr_sz * sizeof(u64)) whose result is truncated to
>    an int. With hdr_sz =3D 0x1fffffff and metadata_size =3D 48, the
>    subtraction underflows and truncates to +48 while the per-CPU
>    pointer sits about 4 GiB past the buffer; the following memcpy()
>    reads from a wild address: SIGSEGV in
>    arm_spe__alloc_per_cpu_metadata (arm-spe.c:1573). Negative
>    truncations fail cleanly in zalloc(), so only the wrap case
>    crashes, but neither case is checked against the real metadata
>    size.
>
>   ERROR: AddressSanitizer: SEGV on unknown address 0x72bfc1d06008 (pc 0x7=
2bec2509395 bp 0x7ffcf4063770 sp 0x7ffcf4063528 T0)
>   The signal is caused by a READ memory access.
>       #0 0x72bec2509395  (/lib/x86_64-linux-gnu/libc.so.6+0x1a1395) (Buil=
dId: f4b9688e06e5cbd9a4d6ce8cb3c53d639fc8db42)
>       #1 0x63754e09dc0b in memcpy /usr/include/x86_64-linux-gnu/bits/stri=
ng_fortified.h:29
>       #2 0x63754e09dc0b in arm_spe__alloc_per_cpu_metadata util/arm-spe.c=
:1573
>       #3 0x63754e09dc0b in arm_spe__alloc_metadata util/arm-spe.c:1622
>       #4 0x63754e09dc0b in arm_spe_process_auxtrace_info util/arm-spe.c:1=
965
>
> 3. Related, found during validation: per_cpu_sz is never checked
>    against the per-CPU entry size the format implies
>    (ARM_SPE_CPU_PRIV_MAX). With nr_cpu =3D 2 and 16-byte per-CPU
>    entries, allocation succeeds and arm_spe__is_homogeneous()
>    unconditionally reads the MIDR at word 3 of each entry -- an 8-byte
>    read past each 16-byte allocation (AddressSanitizer:
>    heap-buffer-overflow read in arm_spe__is_homogeneous,
>    arm-spe.c:1939).
>
>   READ of size 8 at 0x502000000a28 thread T0
>       #0 0x57994bd27dc0 in arm_spe__is_homogeneous util/arm-spe.c:1939
>       #1 0x57994bd27dc0 in arm_spe_process_auxtrace_info util/arm-spe.c:1=
992
>       #2 0x57994bc59a62 in perf_event__process_auxtrace_info util/auxtrac=
e.c:1421
>       #3 0x57994ba1804a in perf_session__process_user_event util/session.=
c:2430
>       #4 0x57994ba21618 in perf_session__process_event util/session.c:3063
>
> Reproducer (writes the files by hand, no SPE hardware involved; I can
> send the generator and the sanitizer logs): poc.c generates
> poc_short24.data, poc_hdrsz.data and poc_smallcpu.data; run
> `perf report --stdio -i poc_short24.data` etc. on an ASan build of
> tools/perf.
>
> The 2026-07 auxtrace hardening series
> (https://lore.kernel.org/all/20260727161705.64807-1-acme@kernel.org/)
> added the *nr_cpu <=3D 0 guard in this function but left these three path=
s as
> they were. On master ec4bfec84a86 (2026-12-29) tools/perf/util/arm-spe.c =
is
> identical to the tested commit, so all three still reproduce there.
>
> Patch below (against tools/perf, no kernel Fixes: tag applies): reject
> blobs shorter than the v2 header (metadata_size < ARM_SPE_AUXTRACE_PRIV_M=
AX
> * sizeof(u64)), require hdr_sz > 0 and hdr_sz * sizeof(u64) <=3D
> metadata_size, and require per_cpu_sz >=3D ARM_SPE_CPU_PRIV_MAX *
> sizeof(u64). With it, every crafted file is rejected with the usual
> "Failed to parse Arm SPE metadata." (the hdr_sz file, which used to
> take a wild pointer, is stopped by the hdr_sz check); a well-formed v2
> file still parses under perf report and perf script.

[Severity: Low]
tools/perf lives in the kernel tree and uses Fixes: tags like the rest of
the tree.  Since arm_spe__alloc_metadata() and its v2 parsing were
introduced in commit 7842a4b6ff69 ("perf arm-spe: Support metadata version
2"), should that claim be dropped and this tag added?

  Fixes: 7842a4b6ff69 ("perf arm-spe: Support metadata version 2")

> I can send the generator for the perf.data files and the sanitizer logs
> if you want them.
>
> Thanks,
> Junzhe Yu
> junzheyu1@gmail.com

[Severity: High]
This patch is missing a Signed-off-by trailer.  Please include:

  Signed-off-by: Junzhe Yu <junzheyu1@gmail.com>

> diff --git a/tools/perf/util/arm-spe.c b/tools/perf/util/arm-spe.c
> index 8d95df23be6f6..46c14b073b419 100644
> --- a/tools/perf/util/arm-spe.c
> +++ b/tools/perf/util/arm-spe.c
> @@ -1602,6 +1602,15 @@ static u64 **arm_spe__alloc_metadata(struct perf_r=
ecord_auxtrace_info *info,
>  		return NULL;
>  	}
> =20
> +	/*
> +	 * The v2 header is ARM_SPE_AUXTRACE_PRIV_MAX u64 words long;
> +	 * refuse to read it out of a shorter blob.
> +	 */
> +	if (metadata_size < ARM_SPE_AUXTRACE_PRIV_MAX * sizeof(u64)) {
> +		*ver =3D 0;
> +		return NULL;
> +	}
> +
>  	*ver =3D ptr[ARM_SPE_HEADER_VERSION];
>  	hdr_sz =3D ptr[ARM_SPE_HEADER_SIZE];
>  	*nr_cpu =3D ptr[ARM_SPE_CPUS_NUM];

[Severity: Low]
Should ptr[ARM_SPE_HEADER_SIZE] and ptr[ARM_SPE_CPUS_NUM] be validated as
u64 before narrowing them to 32-bit int?

With non-zero upper 32 bits (for example 0x100000004ULL for
ARM_SPE_HEADER_SIZE), truncation yields a small positive int that passes
the checks below, while perf report -D prints the raw bogus 64-bit header
values in arm_spe_print_info().

> @@ -1610,6 +1619,14 @@ static u64 **arm_spe__alloc_metadata(struct perf_r=
ecord_auxtrace_info *info,
>  	if (*nr_cpu <=3D 0)
>  		return NULL;
> =20
> +	/*
> +	 * hdr_sz is the v2 header size in u64 units.  It has to stay
> +	 * inside the metadata blob, otherwise ptr lands outside of it
> +	 * and the metadata_size subtraction below underflows.
> +	 */
> +	if (hdr_sz <=3D 0 || (u64)hdr_sz * sizeof(u64) > metadata_size)
> +		return NULL;

[Severity: Medium]
Can returning NULL here (or at err_per_cpu_metadata below) without clearing
*ver and *nr_cpu still cause a NULL pointer dereference in the caller?

Because *ver and *nr_cpu are written before validation, a blob with
ARM_SPE_HEADER_VERSION =3D=3D 1, positive ARM_SPE_CPUS_NUM, and an invalid
hdr_sz returns NULL with *ver =3D=3D 1.

arm_spe_process_auxtrace_info() then bypasses its
"if (!metadata && metadata_ver !=3D 1)" check and dereferences NULL in
arm_spe__is_homogeneous() and arm_spe__free_metadata().  With a negative
ARM_SPE_CPUS_NUM, it also sign-extends *nr_cpu into spe->metadata_nr_cpu.

Resetting *ver and *nr_cpu to 0 on error (or writing them only on success)
and checking for NULL in arm_spe__free_metadata() would avoid this.

[Severity: Low]
Should the lower bound on hdr_sz be ARM_SPE_AUXTRACE_PRIV_MAX instead of 0?

With hdr_sz set to 1, 2, or 3, ptr +=3D hdr_sz places the first per-CPU ent=
ry
inside the 4-word v2 header, causing CPU 0 metadata to alias the header
words and inflating per_cpu_sz.

> @@ -1618,6 +1635,14 @@ static u64 **arm_spe__alloc_metadata(struct perf_r=
ecord_auxtrace_info *info,
>  	ptr +=3D hdr_sz;
>  	per_cpu_sz =3D (metadata_size - (hdr_sz * sizeof(u64))) / (*nr_cpu);
> =20
> +	/*
> +	 * Each per CPU entry has to at least hold the
> +	 * ARM_SPE_CPU_PRIV_MAX parameters: consumers read the MIDR at
> +	 * ARM_SPE_CPU_MIDR unconditionally (arm_spe__is_homogeneous()).
> +	 */
> +	if (per_cpu_sz < (int)(ARM_SPE_CPU_PRIV_MAX * sizeof(u64)))
> +		goto err_per_cpu_metadata;

[Severity: Medium]
Does this check break backward compatibility with older v2 perf.data files
that have 6-word (48-byte) per-CPU entries?

Commit 0ca2c45404ee ("perf arm-spe: Define metadata header version 2")
defined v2 with 6 u64 words per CPU, and commit 99940fd9e145 ("perf
arm_spe: Add "event_filter" entry in meta data") appended
ARM_SPE_CAP_EVENT_FILTER (growing ARM_SPE_CPU_PRIV_MAX to 7) without
bumping the metadata version.

Requiring 56 bytes per CPU rejects valid v2 recordings from before that
commit with -EINVAL.  Allowing 6-word entries and zero-padding each
allocation to ARM_SPE_CPU_PRIV_MAX words (for the unconditional
ARM_SPE_CAP_EVENT_FILTER read in arm_spe__synth_memory_level()) avoids this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230052132.1255=
-1-junzheyu1@gmail.com?part=3D1
