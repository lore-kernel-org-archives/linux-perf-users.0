Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797261677;
	b=3e5EH4o/+9BgIPuhO/FFzLxigM56naXWkkrjnPmFgVtKDov/f+uOrTIaApq7lCuyMMyW
	 iTvP6IevNoT/OvCHlb/bQ4nxL5pGDSHszJ7xXyLGkvOa+mI0XJJ74xNnEWO8dcUjfnkK7
	 2Mu3a0hNexiUUaYX56bZmWqmmkXVbBGoYTuXEe371OvVVO+m8wYjHjptohZF4lLazhEhy
	 QLVCMqXfxPnI7uLQ+ywawlyKzEJNJae5AlV7G/d5P1/vzozZ8gS69lZAF1rs1ykPbz6tm
	 mmuy0j0/y0uKZzk3zI48CeDxq/XJ2oMyh8H/o3kDzYnaOwc3e2RL/qhsyn85ssLcAcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261677;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fimr+d413Id1ZQyyjhN6+PzQpJKMZ25y4Y6YIjwGoKE=;
	b=iBWD6zovGhtGaNs3HFwAQxvHCMBx7U4+SUXVs5DqJnuqhUEKjonojpBYoTfLtGldNyCY
	 XwnQpV2pQeK+IahzGKp7gaK+jqEZHvWGegFSZmpb/kLp3e6WpswUhVW9VYwafbM2E5PVM
	 xh+f9QJAJN+AT5dkF05MlT1B34w3qs1DaDwmHmVBd8TLGq9ArIOrWftcz+ope7eiq18HE
	 Or/Ww1fJEFsT8U5OiI9A+4Ech3g6V92pKVYHi5Og7aU+jZTMnTqGVzQ3AImWnjihJBh6/
	 OkLbsK3v0Uf/I/GhvMNDymgxUrdV0O1QDPUn7AZx7qjzHrTI/ftfkCipnVtQ0Zc2H4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OEDqfVCN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B89D606A31D
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 15:21:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OEDqfVCN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 24C0E1F01566;
	Mon, 14 Dec 2026 15:21:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797261677;
	bh=fimr+d413Id1ZQyyjhN6+PzQpJKMZ25y4Y6YIjwGoKE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OEDqfVCNTkEiZBvArXoH8bUEo2SxgSBIZ/NgJh1dKsK131sf8NvF3Xr0IFfw0vOv1
	 fhEui9kIMaiSrra0MAaC2Rt8xg0ip/uPDbM2w7M+325T2612HEcvrW70vChJm5dNzQ
	 jSNvv6Uw4h+CxzE90jPIi2orl5kAD6Hz11JT0VzU/oaYOaAFE6PdfBE4Bs5NTuIDFU
	 l/AiZjfN/Nk4lTokOQrBku96Tya48hZPvapPXnEnFRU1FvHaZc/c9r7aoOp35Yq5m1
	 vYayVuq05vD3mPU8lxO4nIpxyTeGTXPHSjZ1YUDLCUW/mhtdWSuZ7FeuqbKMV5QUhX
	 +ktVe0PLTPdsA==
Message-ID: <sashiko-outbox-268845@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 04/36] perf cs-etm: Disassemble from the same kcore
 that Perf decoded with
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Clark" <james.clark@linaro.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261214-james-coresight-jit-v3-4-ded477841da5@linaro.org>
References: <20261214-james-coresight-jit-v3-0-ded477841da5@linaro.org>
 <20261214-james-coresight-jit-v3-4-ded477841da5@linaro.org>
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
Date: Mon, 14 Dec 2026 15:21:16 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] perf: get_dso_file_path() trusts raw dso_name without checking
  kernel DSO
--

commit e2192759585613f9956c78404706695c0cf91f4d
Author: James Clark <james.clark@linaro.org>

perf cs-etm: Disassemble from the same kcore that Perf decoded with

This commit updates arm-cs-trace-disasm.py to reuse the kernel DSO path that
Perf loaded for decoding, such as a recorded kcore, and drops the redundant
-k option from the disassembly test and usage text.

> diff --git a/tools/perf/python/arm-cs-trace-disasm.py b/tools/perf/python=
/arm-cs-trace-disasm.py
> index c74f42837eb8d..edc375b97c98c 100755
> --- a/tools/perf/python/arm-cs-trace-disasm.py
> +++ b/tools/perf/python/arm-cs-trace-disasm.py

[ ... ]

> @@ -105,6 +106,10 @@ def get_dso_file_path(dso_name: str, dso_build_id: s=
tr, vmlinux: Optional[str])
>              or dso_name.endswith("/vmlinux") or dso_name.endswith("/kcor=
e")):
>          if vmlinux:
>              return vmlinux
> +        # Use the same file that Perf loaded for decoding, e.g. the reco=
rded
> +        # kcore. The name is only a path once Perf has loaded a file for=
 it.
> +        if os.path.isfile(dso_name) and os.access(dso_name, os.R_OK):
> +            return dso_name

[Severity: Low]
Can this bypass the build-id cache for a userspace binary whose path ends in
/kcore or /vmlinux?

TraceDisasm.process_event() passes sample.dso_long_name as dso_name and
discards sample.dso, so get_dso_file_path() cannot distinguish kernel DSOs.
For userspace DSOs, dso__new_id() sets dso->long_name to the mmap path, so a
modified binary is disassembled from disk instead of the build-id cache.

When dso__load_kernel_sym() falls back to kallsyms and sets dso->long_name =
to
[kernel.kallsyms], a readable regular file with that name in the current
working directory would also take precedence over the build-id cache and
find_vmlinux().

Keeping sample.dso alongside sample.dso_long_name and only trusting dso_name
ahead of the build-id cache when sample.dso identifies a kernel DSO and
dso_name !=3D sample.dso would avoid both cases.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-james-core=
sight-jit-v3-0-ded477841da5@linaro.org?part=3D4
