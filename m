Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797223996;
	b=Vq5iVu+LH8gagqbpWFeKahs5csyQTo56icEnKKZuYjK0oI8erQcZgaduSW5capUKPF4S
	 z+nS78n+8KAB2JTslUvvMZhq+3lnOCymR/0130RIM2+mKKMBEGsEaJnuXIlBCxH1mVbiI
	 hBjK9N8aXbEhItND+0ooDb0gIUxy+4PBo52c8P5hbxUWPQvUnmTbkEYW2CP5/nm5NuLdu
	 bAkZM7EphyQnPHzgaL7c9ai+U2fhOZ709keEt1P7v3S3zhq6vaXEgPIx8jS5XpNQGI66+
	 Z7qNSxPueIQ+HhLDB6GTO7R5fowsxmkPT2SNW4pk5mFSWRlmuw10fR9igFg7bXxTmsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797223996;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wFo/5Vg/Pe9HBWkRUe3XArBJJ9C/W4NTeUC2LQMEraA=;
	b=oe5Vx/pqaOv0RfDqMjcfJPNC1HUn3iXC+IYrlKmJX7c4WCl3wZkUxW5zkClsrutdt7iP
	 C28Lc7dKX9N9tsgTmSSnxIXfRxLvBnQ8R0swB1sorTy4tRpjD3AIJGd8QiRhOgcXLsFsZ
	 dGTHpohhxmcP760jTQvg80BwAhKmnSWCyVI+S4CyPEoeJ3m0UKq9ILjEKXYyZAC0R1wBR
	 0JBwVxRE/nIuQzPKyn14XrXAgXe5dop6lG4ZshZY1PypJ4XNSB1X4Mvhn3sgFhgxx84CE
	 9TIqlALd3ggk5WsMsKDdcvs56erwk02oyQi1ba60kyn2CnF976ARasKONR5LCxvw8Lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gtr44MXI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF227606A31D
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 04:53:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gtr44MXI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A42EE1F00936;
	Mon, 14 Dec 2026 04:53:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797223996;
	bh=wFo/5Vg/Pe9HBWkRUe3XArBJJ9C/W4NTeUC2LQMEraA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gtr44MXI1ZvIN5EjlmJff4RDW95/j6Goo3WpMu6Vci9TWytiNXwM1LhNWxFmpzXk4
	 osRt9Khkl3MYwtwF7w9yhT0EGr4mjgmHxragenk7mvUVN8O3qbkaWC9SHu0gx+3aFI
	 LabYhDzEYt5zV50Mj2Ho/W0EqhoRXVBV59NXUmxsUCZMJzO+G49GKQAs8/89ve9r0y
	 FqquY+rPD5+IhC5dJKWLIEZWspw42lm+nN1sDbPcWFKUx7g0f8vhHVl8CThax+3/FV
	 OlO133Z3GruCWPIng4sL05pOFPFZFTHTuiZ8dH+Q52jGqQlavC8GQfBDwOnCBcPIrD
	 tVtHDa/QB5+FQ==
Message-ID: <sashiko-outbox-267810@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/2] perf/core: Don't report a kernel IP for
 exclude_kernel events
Reply-To: sashiko-reviews@lists.linux.dev
To: "JunYoung Lee" <ljyoung04@gmail.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261214043722.109440-2-ljyoung04@gmail.com>
References: <20261214043722.109440-1-ljyoung04@gmail.com>
 <20261214043722.109440-2-ljyoung04@gmail.com>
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
Date: Mon, 14 Dec 2026 04:53:14 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] perf/core: conflated guest/host VA filtering in
  perf_instruction_pointer()
- [Medium] perf/core: unconditional IP/state reads in
  perf_instruction_pointer()
- [Low] perf/core: perf_instruction_pointer() zeroes ARM32 kuser helper
  IPs
--

commit f8c9fd078793c9955602eefec80e5ee9d5604b42
Author: JunYoung Lee <ljyoung04@gmail.com>

perf/core: Don't report a kernel IP for exclude_kernel events

This patch refactors perf_instruction_pointer() to also return 0 when an
exclude_kernel event samples a user-mode IP at or above TASK_SIZE_MAX,
for both host and guest samples.

> diff --git a/kernel/events/core.c b/kernel/events/core.c
> index 4ab3919ac78e9..b8f6f81e7397e 100644
> --- a/kernel/events/core.c
> +++ b/kernel/events/core.c
> @@ -7858,20 +7858,31 @@ unsigned long perf_misc_flags(struct perf_event *=
event,
>  unsigned long perf_instruction_pointer(struct perf_event *event,
>  				       struct pt_regs *regs)
>  {
> +	unsigned long ip;
> +	bool user;
> +
> +	if (should_sample_guest(event)) {
> +		ip =3D perf_guest_get_ip();
> +		user =3D perf_guest_state() & PERF_GUEST_USER;
> +	} else {
> +		ip =3D perf_arch_instruction_pointer(regs);
> +		user =3D user_mode(regs);
> +	}

[Severity: Medium]
Does calling perf_guest_get_ip(), perf_guest_state(), and
perf_arch_instruction_pointer() unconditionally here regress the PMI hot
path?

Previously, exclude_kernel and user mode were checked before reading the
IP.  On Intel VMX, VCPU_REG_RIP is invalidated before NMI handling, so
unconditionally calling perf_guest_get_ip() now forces a VMREAD of
GUEST_RIP in vmx_cache_reg() on discarded guest-kernel PMIs.

The second perf_guest_state() call also runs even when exclude_kernel is
0, doubling hardware GCSR reads in kvm_arch_vcpu_in_kernel() on LoongArch
KVM.  On PowerPC Book3S, perf_arch_instruction_pointer() now executes
mfspr(SPRN_SIAR) on discarded host kernel-skid samples.

Reading perf_guest_state() once when !event->attr.exclude_guest and
checking exclude_kernel and user mode before fetching the IP would avoid
all three.

>  	/*
>  	 * Hardware skid can lead to a scenario where a PMI is
>  	 * delivered after the CPU has already entered kernel mode.
>  	 * In that case, user-space sampling must not expose kernel
>  	 * register state.
> +	 *
> +	 * A user mode IP can still be a kernel address: a debug trap
> +	 * can be taken right after a jump to a kernel address, and a
> +	 * guest picks its own IPs.  Hide those as well.
>  	 */
> -	if (should_sample_guest(event)) {
> -		return event->attr.exclude_kernel &&
> -		       !(perf_guest_state() & PERF_GUEST_USER) ?
> -			0 : perf_guest_get_ip();
> -	}
> +	if (event->attr.exclude_kernel && (!user || ip >=3D TASK_SIZE_MAX))
> +		return 0;

[Severity: Medium]
Should guest virtual IPs be compared against the host TASK_SIZE_MAX here?

A guest's own user-mode IP reveals no host kernel state, and guest kernel
IPs are already filtered by PERF_GUEST_USER.  Checking host TASK_SIZE_MAX
zeroes valid guest user IPs in PERF_SAMPLE_IP on a 5-level guest running
on a 4-level host, even when PERF_SAMPLE_CODE_PAGE_SIZE is not enabled.

Meanwhile, perf_prepare_sample() still passes guest virtual addresses to
perf_get_page_size(), which walks host page tables and reports bogus host
page sizes for guest code whenever ip < TASK_SIZE_MAX or exclude_kernel is
0.

Skipping perf_get_page_size() and reporting code_page_size as 0 when
should_sample_guest(event) is true would stop the guest-to-host leak at
its source while preserving guest user IPs.

[Severity: Low]
Does the ip >=3D TASK_SIZE_MAX check zero valid user-mode IPs in the 32-bit
ARM kuser helpers page?

On 32-bit ARM with CONFIG_KUSER_HELPERS=3Dy, TASK_SIZE_MAX is TASK_SIZE
(below CONFIG_PAGE_OFFSET), while gate_vma_init() maps the user-executable
kuser helpers at 0xffff0000..0xffff1000.  Samples landing in those helpers
now report IP 0, losing profiling attribution for user helper calls.

Allowing addresses where in_gate_area_no_mm(ip) is true would keep kuser
helper IPs intact without exposing kernel mappings.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214043722.1094=
40-1-ljyoung04@gmail.com?part=3D1
