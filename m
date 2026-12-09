Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796818845;
	b=R1hbDeExyYMHYnnyjtuIatTZm3mjVndkMV4HZddjjzB00Y6X16jaR72+RQphN92xLisz
	 JANLC/XE9dEohA2ibZaV07VbrSTVtZWM0y4pZG5vQ69ICJVZzwB8hgZ9M/7s5u9UlDlxi
	 Mf6Jr7hmvo/5ZWIJ+Rawnzwz1TbZx2pW8CY9Fwo4oQw+/DV5m5aV0UFmxjOkdYVXDnqKy
	 obBbomL6gjQha9nXTzFnoMnqm52n6NIHGdxMJfOwJszF/nMO8ZMTRunmP+40h48L6FYnp
	 qU+Ze5Xk7vLsBW3rBX8CUfFJNlx+8DyVg4Kug2ISAQKaYoI72Kqh14QyvDaOUJpl/Yg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796818845;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=vlcoZHTst8RMYcp8afa6m6FyuZmrAFAugPCflD9pz74=;
	b=cOmj8T0ODyao1RXXwTQPc/TZmQ9JPtZ2LsQ6l+KsrUOWHAA4ha/XUyQDoZgwESkbyQLZ
	 iRFQcodNGzdhOdqbJjYMEEOn4vRqpT+wD5xPhZGbg1I2uXfhZaKV1HBLI0T1lBe7i70pY
	 dxwxR7YFap9d9Jfc9HU3Pm7kXsmHEzvhq2C49PyBOPjcPIvPmceJMwBGOywqZVuRU0kor
	 X8g3aQngoMy/reviTb7h7eHJEPYXu0GYWMJatjRfWPf+89t2zwiyE3m5jaaU0r8LzQ3K2
	 Z8NYgS1DU98FPNm+hxt7vOYoJu121zh1e9vIh8Eeu7h++xX5WdU1tljp1Tqul+OXAgQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=gvFALcXP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.47
Received: from mail-oa1-f47.google.com (mail-oa1-f47.google.com [209.85.160.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F77A606A696
	for <linux-perf-users@vger.kernel.org>; Wed,  9 Dec 2026 12:20:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F77A606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=gvFALcXP
Received: by mail-oa1-f47.google.com with SMTP id 586e51a60fabf-475920b9ca2so303585fac.1
        for <linux-perf-users@vger.kernel.org>; Wed, 09 Dec 2026 04:20:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796818843; cv=none;
        d=google.com; s=arc-20260327;
        b=mCpDYL8hkl63Wmf5FSESZiBOEiv5Bq7zRKGJp47F6ehEzo5PM7hNNspYOtx6e7XIOq
         ks+QVjMp33u6AKM7lHZs4djaxc7Q8zq+LQDQPJzuskenV31Emba0Egi9AEhcbcqLPQOk
         XuqZjMHLFcIgdWXldLrcjTDzGq8SU+t2tVjMM1bPw3aVWdyoOUVHJe59K9vXsU+lBjI7
         pvEpU4RnY+NYUHsd14qt3jihbscxMaxIreNhutInQM1oln+cMla9llpUgwBw8OVJ1M13
         SiiPJ8rPd+C9d/rKP4FHDNgOYMztXFpMJhfwr1HhdJKe6DSU/xnTaKElVDf7XVVEamRg
         YrsQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=vlcoZHTst8RMYcp8afa6m6FyuZmrAFAugPCflD9pz74=;
        fh=oM6+U69anXtam1F8NBuXkxyrmJufNa7ilcJ81yytDUY=;
        b=dHc+kYP1Isyuxgg6ACxbNIk/CiupDBSal63k+uSoOR1hVQxlW2JeL12IGSZidJ8h7Y
         odPLDCNp2refX1nCw1QwuFSgoT6g2vlEYuLSuigyLujo4VNjn8atN+BeRV+QeIcf2ll4
         JUtqVG1hURCJwTpPsePEppBwWAjYk6dhqAtk1hq2ckq+sEpwb44rKr6mAazbojTiPrEZ
         tbgLgSej5Mna1sWjKHQ0GvwyzdDRdpMjh19BCLLi+sM/cjarRLoOBGCNwrHJ8F5QsSy/
         mz+GnFOpB/gWilF8LefbFkeCcwn+gDeqr2/c5nK6O6QX4Q9gTtTbJgrrBuKrHMeoQ+zz
         0rUA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796818843; x=1797423643; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vlcoZHTst8RMYcp8afa6m6FyuZmrAFAugPCflD9pz74=;
        b=gvFALcXPWJlvI6K4RFB3iYo1EPxAIyin7Xuks8OFNDIiBRmip/t8MhOFLG3K/GeZVc
         SlUabY1cq3WBaAJRz4Jd6+3hhtiuZB3CzdlGG08aESMyK+jNg1w9boOuberH4FEnVgWe
         ji/mlK00imwStHMhuYEoRAZdAt5UnASlELpUx3lb3zu9OtPhHK4ato8GSs80Jn1oUZxh
         ft8RF+vOiilW0j9bzJsxruGC8vkX5uqCPY8TJXTo8hI4XFER3lWnbDjcHdnA0GUFwhty
         LfmyTBgGYXjSHFCIc3vca03By7XZJCq3I+xgxOn8uHsVeBwWfw/BOz/VoxNnyMZj2nab
         G1Vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796818843; x=1797423643;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vlcoZHTst8RMYcp8afa6m6FyuZmrAFAugPCflD9pz74=;
        b=Iw2jc1TGan7/r60IO0vyqIYagmSRGUBlSSv4LBMeF+945rVEvivuCwqHg3gTklKSNG
         UwQkt08sXYhRgz1LiZvAb0wm71uYdZzttM3hzckV0ak4XqUlLUbVTv2Zm4n+ZUI8H1IH
         ikcoHlKLO51zEPTJNt8kVpCPiSl1LorXBDJzu8fQh638OJkn9GQ2DibY+ntjf4PBV9OP
         BiHzR2z8zJZVd9alrr2tePhQ1fZUy6OQTRrBATlA6EihQhaMiZV4tL/4GhCQb7t65p2b
         p6iVI4nfaGP9g1Uubq4aqIhFi837cV5kW5TOzDHiqPKlr7pSUa9lEPvSIdtYvJ6kTQGU
         MSfQ==
X-Forwarded-Encrypted: i=1; AL+hErFL4xU5egaHLDcz6Kq23jvlPSdWMUzvznY/MIVWo/dJuNqvHOwea1bRB8qph5nnGXzVnPaFBEy4IP2z6gNdcVOa@vger.kernel.org
X-Gm-Message-State: APuU4Z/0gsWJMmN3S7vvLbISwtiXB8GUpjIJ/5tEXtl355KGKxTjlAWw
	KfdM+CyjsO/JasdtPonpRRciYrz81sYG171ihNpMd5Bfe3gOVWrCYfMBDEYY9DZYu2McwkBL1Zj
	S5/7IoEbNUDkpZhduXJIRrlLa9pGbIOkvy3YN7suDxg==
X-Gm-Gg: AZFdTZcg0zxkAblCsr1EBz/XVGhbd3O/g5PEvmZLcX2rQt8blOBGDtQoQiPQTMxqOM/
	daZT6hNEdpdEGP7fzg7g9gv20Us4pz5rRzU6MEGSiNwnrohjImGKGOYoDN4BTW01gj1p1Y0GOsE
	/Meh/cqbDwCGsm3vsoAKfKYPzuX9zFr47wbHEMwvf6pcYZs5M3UQXqaVcdumGcPIb2eSA7XqltH
	0UyDyO6aA/RLV0h8FFQpVVFyi0nqXt7is6CGFNox1SE84MrEw4eL1cdkPeQYF1IHdTHtDeGjZHc
	u949PTAmM97JKCPh4BVg/3iRC9YFpqgptiUX6dFckMYAInieXVpk5+EmbXi7BksDKpinDHPFJc+
	6778bj938f9DC4mgwAotO2GA5MiaiMkLqkhWWdDs=
X-Received: by 2002:a05:6808:660f:b0:55c:8ee:a9c4 with SMTP id
 5614622812f47-57f93df7931mr2067554b6e.43.1796818842720; Wed, 09 Dec 2026
 04:20:42 -0800 (PST)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260807-counter_delegation-v9-0-58658104e487@meta.com> <179680500590.1711737.8437743032289997375.git-patchwork-notify@kernel.org>
In-Reply-To: <179680500590.1711737.8437743032289997375.git-patchwork-notify@kernel.org>
From: yunhui cui <cuiyunhui@bytedance.com>
Date: Wed, 9 Dec 2026 20:20:31 +0800
X-Gm-Features: Aa3M54o8QWKYq_DyZaaizIpwxKTmoukjFMJvPfNI3nXoJfYYBC-CL0JHUxrT01E
Message-ID: <CAEEQ3wmS6Lg5HiEcPMYBpRigS5dMTUiAhDWBa72eV2XHSjkhYg@mail.gmail.com>
Subject: Re: [External] Re: [PATCH v9 00/20] Add Counter delegation ISA
 extension support
To: patchwork-bot+linux-riscv@kernel.org
Cc: Atish Patra <atish.patra@linux.dev>, linux-riscv@lists.infradead.org, will@kernel.org, 
	acme@kernel.org, anup@brainfault.org, irogers@google.com, robh@kernel.org, 
	pjw@kernel.org, mark.rutland@arm.com, jolsa@kernel.org, krzk+dt@kernel.org, 
	james.clark@linaro.org, namhyung@kernel.org, 
	linux-arm-kernel@lists.infradead.org, conor@kernel.org, 
	linux-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Paul,

On Wed, Dec 9, 2026 at 4:30=E2=80=AFPM <patchwork-bot+linux-riscv@kernel.or=
g> wrote:
>
> Hello:
>
> This series was applied to riscv/linux.git (for-next)
> by Paul Walmsley <pjw@kernel.org>:
>
> On Fri, 07 Aug 2026 01:08:55 -0700 you wrote:
> > This series adds the counter delegation extension support. It is based =
on
> > very early PoC work done by Kevin Xue and mostly rewritten after that.
> > The counter delegation ISA extension(Smcdeleg/Ssccfg) actually depends
> > on multiple ISA extensions.
> >
> > 1. S[m|s]csrind : The indirect CSR extension[1] which defines additiona=
l
> >    5 ([M|S|VS]IREG2-[M|S|VS]IREG6) register to address size limitation =
of
> >    RISC-V CSR address space.
> > 2. Smstateen: The stateen bit[60] controls the access to the registers
> >    indirectly via the above indirect registers.
> > 3. Smcdeleg/Ssccfg: The counter delegation extensions[2]
> >
> > [...]
>
> Here is the summary with links:
>   - [v9,01/20] RISC-V: perf: fix resource cleanup on driver probe failure
>     (no matching commit)
>   - [v9,02/20] RISC-V: Add Smcsrind and Sscsrind ISA extension CSR defini=
tions
>     (no matching commit)
>   - [v9,03/20] RISC-V: Add Smcsrind and Sscsrind ISA extension definition=
 and parsing
>     (no matching commit)
>   - [v9,04/20] dt-bindings: riscv: add Smcsrind and Sscsrind ISA extensio=
n descriptions
>     (no matching commit)
>   - [v9,05/20] RISC-V: Define indirect CSR access helpers
>     (no matching commit)
>   - [v9,06/20] RISC-V: Add Smcntrpmf extension parsing
>     (no matching commit)
>   - [v9,07/20] dt-bindings: riscv: add Smcntrpmf ISA extension descriptio=
n
>     (no matching commit)
>   - [v9,08/20] RISC-V: Add Ssccfg extension CSR definition
>     (no matching commit)
>   - [v9,09/20] RISC-V: Add Ssccfg/Smcdeleg ISA extension definition and p=
arsing
>     (no matching commit)
>   - [v9,10/20] dt-bindings: riscv: add Counter delegation ISA extensions =
description
>     (no matching commit)
>   - [v9,11/20] RISC-V: perf: Restructure the SBI PMU code
>     https://git.kernel.org/riscv/c/2d54bac9e935
>   - [v9,12/20] RISC-V: perf: Modify the counter discovery mechanism
>     https://git.kernel.org/riscv/c/d03059d2681d
>   - [v9,13/20] RISC-V: perf: Add a mechanism to defined legacy event enco=
ding
>     https://git.kernel.org/riscv/c/e0cbd78868fe
>   - [v9,14/20] RISC-V: perf: Implement supervisor counter delegation supp=
ort
>     https://git.kernel.org/riscv/c/14e7a76e9638
>   - [v9,15/20] RISC-V: perf: Skip PMU SBI extension when not implemented
>     https://git.kernel.org/riscv/c/0a44572cfe1f
>   - [v9,16/20] RISC-V: perf: Use config2/vendor table for event to counte=
r mapping
>     https://git.kernel.org/riscv/c/9ef0496c5dfe
>   - [v9,17/20] RISC-V: perf: Add legacy event encodings via sysfs
>     https://git.kernel.org/riscv/c/b2fb86c9da47
>   - [v9,18/20] RISC-V: perf: Add Qemu virt machine events
>     https://git.kernel.org/riscv/c/8aed2e9fc76e
>   - [v9,19/20] tools/perf: Support event code for arch standard events
>     https://git.kernel.org/riscv/c/13c07cf38645
>   - [v9,20/20] tools/perf: Add RISC-V CounterIDMask event field
>     https://git.kernel.org/riscv/c/b06114f8e746
>
> You are awesome, thank you!
> --
> Deet-doot-dot, I am a bot.
> https://korg.docs.kernel.org/patchwork/pwbot.html

One issue in the applied 14/20 (14e7a76e9638): the firmware-counter
branch from the v9 patch is missing.

    } else if (pmu_sbi_is_fw_event(event)) {
            ctr_mask =3D firmware_cmask;
    }

Without it, rvpmu_sbi_ctr_get_idx() only searches *rvpmu->cmask, so a
firmware event can never match a counter. Together with the
uninitialized cinfo in 12/20 (d03059d268), firmware perf events are
unusable.

Since the applied patches differ from the v9 posting, Sashiko only saw
the v9 code. If the applied versions were posted, Sashiko could review
what actually goes into v7.5.

Sashiko still lists a number of findings on the v9 posting:
https://sashiko.dev/#/patchset/20260807-counter_delegation-v9-0-58658104e48=
7%40meta.com

Thanks,
Yunhui

>
>
>
