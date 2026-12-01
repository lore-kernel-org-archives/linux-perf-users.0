Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796106665;
	b=WuJVaULMJCxatTMRlbkJcPM7USyC3O53ic/cHvukrpVJaamnuP6rNZM0XAE9q6DSU/NR
	 1TGoGNFHgceQobowBkbFCWjN5vIvv1RCKkpcXE9B3mB6BFgvQAphdojvLVFszLy5x3Yv0
	 2LC60w7SJxsioXsZPCdzfdB905Tax5XIgj81CzSgWnErYJc5lOpK9nSjvDk1kMiq5IBpI
	 /eoZpE7FQvnyrt9H91tOUVS2znvjwSRmSrG0zhrfOUlzfCuQUhHKIOVp6YANUs14G10gw
	 Iuxeb3rQjxm8jNd4dSBW2hoGG11oqtAuBDIHULLNyodVx4xdvZdP1Xy7pBgjMV3D/Bg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796106665;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=8J87eJINjD1E1fb9ROQQNXgS02BfumjEM0qugY23vZA=;
	b=FRz9d8UlPRitH3RiKuqzCMD9WqK6T9BL2pbyegZVn9v2a4tu/mMnMnodneQrw/uGCA1I
	 FhV3Cp38ylCVsoaAspGvuo6WbkQAtPAGCnqcbCU2hDQGA9DoncgAoWpPjtC5CqcEcJyim
	 Oqp+/bA8c/GZrSFMOTOsQGqqtRJbA1skTrIq1AbA/p/YSYEX8s4jonQSjfLGhpqXPX7d9
	 GEglgKGjgnHtc7XomNn3lxJ4B3XplLsoJEAYCg4hW5MzO9BmZakg5GPyK/wzN49SlDhwa
	 YEc0wV1vFphcMNlNlJoI1CwQTKis6AnEmTNrKo+2RaM/8tkHwCY3rAX5LVL/1DShHQw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Raf2ZW8z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 516C2606A320
	for <linux-perf-users@vger.kernel.org>; Tue,  1 Dec 2026 06:31:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 516C2606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Raf2ZW8z
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-55be673e029so2617821cf.1
        for <linux-perf-users@vger.kernel.org>; Mon, 30 Nov 2026 22:31:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796106664; cv=none;
        d=google.com; s=arc-20260327;
        b=s9zA2c/FVagFCbi3sfs/BUcLqmdaodA64JjLrCflcTmI2i3bodfaHp9lHm8mh7un4n
         Z9F5+9R+ELMd91dvSArjaE6s6kvn6VUcgssqS6386e3JlTPQM776eOC40aAIawMUM1vK
         cht8IdEdF7GH24bU1+kdmTbmyuvfohqJrRxHmNG5UhDTZa1vCA0pNYbuS2T81VzIPeXO
         hHx443dgqDxGuLgxaSWr/AbVZ7q9xc3j8vBlpklm85lskJ+TDcjIXCrMJRQy4LE/2gBN
         4ccg6B/97ITBz9ZuNPMexXe1YEaXke3PdDe+SCuAIbZYqiYBdgHksJUtWp13FqRmBWy+
         ccCA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=8J87eJINjD1E1fb9ROQQNXgS02BfumjEM0qugY23vZA=;
        fh=DcLS/Jd8c6Hrgj2GU2fnRw6x1mDGFip2zF8u4XtqxYU=;
        b=Ed0OXfHXDnKA73sI/92cEuG5n1bDUoCwi+8E2u77XnwSldtZcsaSsZ++s8TpYyNohG
         VucMvplXRsop/k1mBA2uOSGOQEVCFWVW4q9WaQamtDOQuRDsAvqxdzBiIKblI6ftquLR
         nqKoWoPpNYILfD2i9IB+S0veq2qp8yBHfbXj7IgEpQaIvO0Wu2+p7Cc4bAmFFNwbWi53
         VU4XC3FikET7XeCJsrdubuvxk2kH8v+qegjLAd8JVp3LvCTocME2DfYaCiEIe8kQ4Xi6
         ILrgeN3sAaGxf8o8qLwG01tolmvlqhKx2iGEpXlm/fMRtNur21o9+yhokg7/OKRRnapI
         ef2w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796106664; x=1796711464; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8J87eJINjD1E1fb9ROQQNXgS02BfumjEM0qugY23vZA=;
        b=Raf2ZW8zC/v7p1eVumgtG4SLDYzUJKeXy65LO6u7Y6/vKwcq5F+3Ehom9/Vb7dA5li
         aIRYLS0SoiISe1uVqBFQsCPcOMxjOxgP47bKdGFLH1acWFSnp9NS6I4RDCQ32ihCVkoQ
         5OA/fNcHDtoysVi6KtypSPaEO+yD39NV8a8NYxP0Qu55XS9G0QTictiIjyfdR8e68Iwo
         zPmYEezfyae+Vvh1jRqEnjy5qN0BdWdY+zSDp2y0ZtfBVTVJfe2lcnKZmG3TSyZIuLjV
         jGIOtlvf87fP38K8ddWnwv2Z2bkWdNkVIG6EKBXYQUoVTRGhA20tMX8t/YzIcZ2Vq5Hs
         ohnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796106664; x=1796711464;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8J87eJINjD1E1fb9ROQQNXgS02BfumjEM0qugY23vZA=;
        b=rVFwnpMapeZgany0qJN/MxoVbAcr9JmBVFqCDRSTpWXMLeRDLiF2BCiQM2lsrbl7cG
         gz3LrDk1a9E4GoJpt74JSLyF8B+pHaGnSMfYglWScNfnmArcKzQRFYvhBdA3k/pw4ewO
         GUYwaWhvCC61hHhJccCCxQg6rDxcV8/i1ypBWQViesOpYfQnU7fT/ZIYxH4qxUmzlSIF
         pAnB5hS578qbmbiQn/dWC6/i13w6VfYA/V7TmBLmWf6RM8fIp5fQGOmKn5+i0uuHIWOq
         YSZDd2uh6PJOx4T1wRNsnLCuAaYGdKjKH96jwiuNhPsddZW66jovBZYoVuOcF9FuOUSc
         Tv5A==
X-Forwarded-Encrypted: i=1; AL+hErHp7P9Lm8/XEpxxnytphtPl1ZERaDprG1ZYsXg3PcINZ22ydBEaWlXFeVSVDfPt75Axl82sHd/R52O9flVuGvCX@vger.kernel.org
X-Gm-Message-State: APuU4Z+bQOs1g9zI1b7L8wCoQGoT7gn/IUx26h/PBYB58/oB7ExWZmmk
	1UuhBix/ZrrQxa3xEOUMLSaudHbl/poVwwscv/YbBdpoUUtnSfboBKSlK6aLNn4ZTlSnvZGGTn9
	pOfJOZ9FzQDiPeZ2d8LB8a3cyrHFhzSYWgco6oMo9
X-Gm-Gg: AZFdTZfQnucDezeiW3Hi0GlsmepMxT7DKkfbsCOJqMny7HYVCnUzAYktycNhomjFGwp
	QePM9lAiSXihLgNo1GkBUo6lr/B7s5L3/+mZ6FeuXtFD6qgUv0nJxwc0XQxtBAj44OF4HGnr5nc
	+pbSf5NjdotknAmFOT5zUGlirWqFiKSh9wwIuk1IrYTbL/Qy7K7oaNxvpthnsFIurlicsg5mua3
	CimkJJ62JH6W5PMuUy16cLFDigM9NEqTruyPfkdkOIYwEoLnu7e4r0zTXBXNBzktLdEp6TjF23E
	wjo79wh41JHTsUVZxq9si7J+ewUwikwszwsbeJADQaYdK3iwNGi75NpMDVr22Ihl4MBu4qXCE8S
	GVJvZ2NCYFHYdhWMfLB1/d8oUpOnwXDtbXUCN
X-Received: by 2002:a05:622a:124a:b0:535:bb33:6351 with SMTP id
 d75a77b69052e-55d87fcff29mr191581361cf.1.1796106663246; Mon, 30 Nov 2026
 22:31:03 -0800 (PST)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201003708.1806748-1-dapeng1.mi@linux.intel.com>
In-Reply-To: <20261201003708.1806748-1-dapeng1.mi@linux.intel.com>
From: Ian Rogers <irogers@google.com>
Date: Mon, 30 Nov 2026 22:30:52 -0800
X-Gm-Features: Aa3M54oqp1umxS5pAV74agYzyDjl3aIaDG57-ChOYAEEvtIKpILcjesDmzQNdMQ
Message-ID: <CAP-5=fUX29ngSrguyQMdoyYXt4pmiwyHKNsA5tqS9Z3zbT_hfw@mail.gmail.com>
Subject: Re: [Patch v2 00/16] perf/x86/intel: Fix multiple sampling and PEBS
 bugs (Part I)
To: Dapeng Mi <dapeng1.mi@linux.intel.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Andi Kleen <ak@linux.intel.com>, 
	Eranian Stephane <eranian@google.com>, linux-kernel@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, Dapeng Mi <dapeng1.mi@intel.com>, 
	Zide Chen <zide.chen@intel.com>, Falcon Thomas <thomas.falcon@intel.com>, 
	Xudong Hao <xudong.hao@intel.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 4:45=E2=80=AFPM Dapeng Mi <dapeng1.mi@linux.intel.c=
om> wrote:
>
> This series resolves several recently discovered sampling issues,
> alongside a few potential bugs highlighted during the Sashiko review.
> - Missing validation for 'bts_active' prior to handling BTS events, which
>   could lead to kernel crashes.
> - A lockdep warning regarding a missing 'ctx->mutex' hold during LBR
>   counter event initialization.
> - PEBS sampling failures following CPU offline/online transitions on both
>   legacy PEBS and arch-PEBS.
> - Missing calls to x86_pmu_update_perf_regs() on multiple PEBS/IRQ error
>   paths,  presenting a risk of out-of-bounds memory accesses during SIMD
>   register sampling.
> - Stale or incorrect counts reported by PEBS events on platforms lacking
>   counter snapshot support.
> - Incorrect count and sample period calculations for non-auto-reload PEBS
>   events (typically used in sample frequency mode) on arch-PEBS.
>
>
> Patch Layout:
> - Patches 01-02: Ensure 'bts_active' is verified before processing BTS
>   events to prevent potential kernel crashes.
> - Patch 03: Address the lockdep warning triggered by
>   for_each_sibling_event() while iterating LBR counter events.
> - Patches 04-06: Fix PEBS sampling failures following CPU offline/online
>   transitions on both legacy PEBS and arch-PEBS.
> - Patches 07-08: Correct two incorrect iteration boundaries in the PEBS
>   buffer drain helpers.
> - Patches 09-10: Ensure x86_pmu_update_perf_regs() is invoked on all
>   necessary error paths to eliminate the risk of out-of-bounds memory
>   accesses.
> - Patch 11: Fix stale counts reported by PEBS events without counter
>   snapshot support.
> - Patch 12: Ensure sample records are output to user space for
>   non-auto-reload events only when the full sample period has elapsed.
> - Patch 13: Initialize 'arch_pebs_index' to 0 prior to writing the MSR,
>   preventing a potential #GP due to uninitialized reserved bits.
> - Patch 14: Restrict programming of the ACR reload value to events with
>   non-zero 'config2' fields, avoiding invalid reload values from being
>   written to the matching MSR.
> - Patches 15-16: Resolve incorrect event count and sample period
>   calculations for non-auto-reload PEBS events on arch-PEBS.
>
>
> Changes:
> v1 -> v2:
> - Split the complete patch series into two parts to keep the size of each
>   submission manageable, following the discovery of several additional
>   issues since v1. This series represents Part I (focusing on
>   simpler/foundational fixes).
> - Addressed newly identified BTS issues. (patches 01-02)
> - Added missing calls to x86_pmu_update_perf_regs() on multiple error
>   paths to prevent potential out-of-bounds memory accesses.
>   (patches 09-10)
> - Fixed event count and sample period calculation bugs for non-auto-reloa=
d
>   events on arch-PEBS. (patches 15-16)
> - Applied miscellaneous cleanups to address findings from Sashiko reviews=
.
> - Rebased the series onto the latest perf/core branch (targeting 7.4).
>
>
> Tests:
> - Run perf stats/recording/LBR recording tests on SPR/DMR/NVL platforms,
>   no issue is found.
>
>
> History:
> v1: https://lore.kernel.org/all/20260928074309.898043-1-dapeng1.mi@linux.=
intel.com/

For the series:
Acked-by: Ian Rogers <irogers@google.com>

Thanks,
Ian

> Dapeng Mi (16):
>   perf/x86/intel: Reject BTS events when BTS is not active
>   perf/x86/intel: Check if BTS is active before handling BTS interrupt
>   perf/x86/intel: Guard leader sibling walk on nr_siblings
>   perf/x86/intel: Reset active_fixed_ctrl_val on CPU teardown
>   perf/x86/intel: Reset active_pebs_data_cfg on CPU teardown
>   perf/x86/intel: Reset cached acr_cfg_b[] and cfg_c_val[] on CPU
>     teardown
>   perf/x86/intel: Pass correct PEBS counter mask to no-drain update path
>   perf/x86/intel: Limit PEBS counter iteration to valid array bounds
>   perf/x86/intel: Avoid calling perf_get_regs_user() for SIMD sampling
>   perf/x86/intel: Don't inject fake PEBS overflow for non-guest PEBS
>     event
>   perf/x86/intel: Fix stale PEBS count without counter-group support
>   perf/x86/intel: Check period setting return value for PEBS events
>   perf/x86/intel: Initialize arch_pebs_index to 0 before writing MSR
>   perf/x86/intel: Only program ACR reload value for events with config2
>   perf/x86/intel: Reject ACR/arch-PEBS events with sample_period > 2^32
>   perf/x86/intel: Fix incorrect count calculation for arch-PEBS events
>
>  arch/x86/events/core.c       |  28 +++++-
>  arch/x86/events/intel/bts.c  |   7 +-
>  arch/x86/events/intel/core.c | 174 ++++++++++++++++++++++++++++++++---
>  arch/x86/events/intel/ds.c   |  77 ++++++++++------
>  arch/x86/events/perf_event.h |   3 +
>  5 files changed, 241 insertions(+), 48 deletions(-)
>
>
> base-commit: 86a52e8d105ff74d5fa8c1694df53aa026f7dd62
> --
> 2.34.1
>
