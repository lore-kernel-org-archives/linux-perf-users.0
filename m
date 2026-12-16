Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=74.125.82.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797441693;
	b=IY0sJPtmPQCBqIEURmItBinVKzHgEmAexvb5jEmmDipyaE+kZjS4o56Y8fgXA2O0vW19
	 LSOsHkeY8bN2rMP/NLNwycEMS0o15P7rLHEiZqqSBOrngM8msbYiV851kk6CYGpvztVGC
	 tUHh1nsLtkxyj+QdugXPsA822WwzVV4mCNh1rDBSqaINvf93cmvosldD0gfq2tlpTVkUl
	 pZBESzNmHGWm4LeCUmZDCM23E7txcy/r3K4oHznqTDIjcy03uHGqgiHAOL6etzqWKpHV3
	 hxx7MCSyt6cphadHZ1Hdas5QWydoJG+SBPFzrFZZOYkMDkc8XI6UXXJgyOZsfoMaAhA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441693;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ewZQ57eIe44pceKYXKDQogvpHxcmsOziVBKNJ8211Ns=;
	b=gIwuddhwh5GuV6brzIdNI1rSKMYRsZW6iK6lMlz/z+RohmxofWsDnm3j2Xy7PZiTN9al
	 Bv8P+NvT9cNUkqDk7fxTV8Fj4P98hJEoMKLYIwWuTQSxTBa5RMI25EV+T5aB6r3orCyWz
	 5NmF6+UWh5/Wa8KLAev97qPIb9K0rcvnPe2cTrTsd3oP6xB8n+x7ZVTITiPL66BK9q268
	 oIt6W+Wh99GRnEn/XRNCFhsy9/fDFcQkT+PMXFWwoSo68XLPo2WHfndge36QDiM5hS2g7
	 G+1B5ZBPUw8y3C8eszAkAu8t96JHPR2yTwGDmoogxiFzdWVKTQ1QigSAO7A/tfmFbfw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hFUgcz++;
	arc=fail smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9563D606A31D
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 17:21:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9563D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hFUgcz++
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5ffcf160dso2171642c88.1
        for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 09:21:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797441692; cv=none;
        d=google.com; s=arc-20260327;
        b=HUy/cxDV+YrCsH37e+P2+bQiZcX5RJm3U8TQbcNTKEH72+yg0O2Ei+i/BOkUGEmgIF
         e3pZ6lZ43FmoWSGdgg9tU+oi7vncKIwXy7uXiayQ2EAnONLedCoSYEC/+hM5+mLw+e/9
         ftLoamtggqpAqdX9AOAUKrvML1bfTma9pZB6ouH/Pj3pFA4+Og/Gvl8QyuOl7Zd6pyt1
         96LV0yn5fcc+OZysjeiOyQQMJ/YjDIU6ipXy8IMyFCorc4Pw3dn0UqcFVJBGHH24lY0M
         wFjq7JN7XT5Qwff+0PxWuMnyjn347ox1mENjBZguYdPVtPhuzLf8wJTVAAbKYeRI4hBg
         TfIw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ewZQ57eIe44pceKYXKDQogvpHxcmsOziVBKNJ8211Ns=;
        fh=ZbjUBsOHjVtSPfUVSOwUDi0sUoTaGgaT3/zqfMnImLU=;
        b=EAZundfOB5TSAxcGPbMdOrGmX75T0hsYqc4uUEzRUtSClGVchx9lehQSwFGK1xeYy3
         rH7iFDk0P5YFnp4pIN94N54XhriS6U9Jyr9zVkxHiJc/kmofPGL6/k3jikJO/Chk+gSw
         PpiZFKdpjYaE/1HneCdn6pZHqZWpI5kf7/4Jt1+huN3V2VA5hIKnrTOMI3oRcHqrKcFL
         DlbmuR8l2GlcN85s/9ErCi+X5ut2jkcAeK3czfq4fboyJK5twicZ+hWaMWlT0oYkr9lX
         wsP+BB2avygw0QrLM4Div2i81cCi5pgi6XfvgcCRISdxoYA9H0mpyH48qaPjuYoLUQfi
         4bSw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797441692; x=1798046492; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ewZQ57eIe44pceKYXKDQogvpHxcmsOziVBKNJ8211Ns=;
        b=hFUgcz++ekj7RJUekjAAcUWKkZZsWGMh+cSlcHgOGRzImaV0CRlb9h7MerAqFRmGDq
         tvCTqqfU+riMxwRiUaoy/ZnyTyFNymgCWCeOO2R4N2cgf9Zaqz6oQztnnxylhMgDc8g2
         oIxoxy5CicS5AmbbyPKSWWF9qjnSNtSKn/ZETL/gIlDQIQPIcVO3AN/shbLdg5bvC63D
         KfLjhv4V4jBnoKokJ+BaLdEE+t9ajsjtjJDBfBVnKLXGMzmI9kzJuxWZg6MXdPRpbA77
         TjndEsP0T8X99nObthkyR3c76ku0GFcLsGU7OKIJ89CfBTD3ROAR4JhbISHEVIfT7oTF
         9yRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797441692; x=1798046492;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ewZQ57eIe44pceKYXKDQogvpHxcmsOziVBKNJ8211Ns=;
        b=It0GDp1hIgTcn2ow/zC2nWppNGTqZVFT/mB/pEqnxDFFb8vLgXU4cVUZ8BPODX+22d
         hVYSjsNg0YZYFEqKT9Og++k0txAc2HJSwEf6c9vt57qRtpX2jEWW4nCZSAbcW0okAM9F
         tl/9SsGPyYnI7uJtly0Yn/If7NmwswStCpIgz0p/R9sMBkTaVe5SgIUZaCN3vnS4A8Fq
         tVnkBjrgAFsKmgjvX4c+ZBiZ8HscQXUMadp5YKTqujvOdhYhoRhg0QpUrpHZg5QJtFNy
         3uhz09C0+DxOPbssouSUihLImp1J/kve2ecw22hpw8BME9S+Gr7ixyejcoBdSQPfQgRS
         enBA==
X-Forwarded-Encrypted: i=1; AL+hErGdJVt6MhzrwUJ4/8qrAUEmXIPlwz4I0ULthi2RuLTFSmG52de4sjB3WOMjPtmfRQHZQiw4p6eMhl3PZxpgikE7@vger.kernel.org
X-Gm-Message-State: AB4q+uEzp8AvF5HHzx1Aowm+++FBGV6wk2yVTcn6LmdANYx1FaeErdmI
	AStwGAOC9pNXeXb1bn1ILHad1CAcwHa6GgIsxAFmN0hOge4u0bRNQ+VhilSZP8s25WVSEZytc5d
	Ae/g2ZrcL+wfTiowjuPuLTAihEzu6ZKN2ihmj4iYE
X-Gm-Gg: AZFdTZdoAH5LaZb6joNCiMFI2e0THn9BPR5UWnIaUuBWErtYBXYW/RuDCrYxfk12FpU
	xj517PnSxiu0M8uj71AEF985tXIzy7Pk0C5ucGzMjfJWRVClnCnGORJSz0PW7mIFpwelWaGqzDB
	ZT0k326iac/vA8Hg78z2AIEdSchZPuHVD6DUVLArLlSgy2uNHNPsN3G16Hs9IL8w67xoblx0X28
	ROdNjq+A4muzQnOgKszRCNB6F6NhvKwj8ZWbcgeO8Eb6/swZz0E+cCp6VJqWurbb1RbhP0AQAXM
	z0RYQ+35DfSaFWbUEDu0Y6hgO6HvYsGXnQFTELC3XxMi+Y8fr/0gSC4GTyGJvkvgqZnI2mwHgb2
	dT8lIsCOD80SGi3DRCiOAIZJGX+5LINmKbl5VjSyvAit4Q2j/KuGNAOSd
X-Received: by 2002:a05:701a:cb88:20b0:1b7:732f:f18 with SMTP id
 a92af1059eb24-1b8ebfe4908mr2593438c88.11.1797441690809; Wed, 16 Dec 2026
 09:21:30 -0800 (PST)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215193523.985078-1-zide.chen@intel.com>
In-Reply-To: <20261215193523.985078-1-zide.chen@intel.com>
From: Chun-Tse Shao <ctshao@google.com>
Date: Wed, 16 Dec 2026 09:20:54 -0800
X-Gm-Features: Aa3M54oAwQYpxUVZDz_kZNFTk-sfQluwiKlqV-FIsejk-3Oq0JB8G7fV5jO70rI
Message-ID: <CAJpZYjWo99ubuxGn6qUg+dKj5HDo04=TAv=tyLuQrsLp8e34QQ@mail.gmail.com>
Subject: Re: [PATCH v2 00/14] perf/x86/intel/uncore: Fix 64-bit counter config
To: Zide Chen <zide.chen@intel.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Ian Rogers <irogers@google.com>, 
	Adrian Hunter <adrian.hunter@intel.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Andi Kleen <ak@linux.intel.com>, 
	Eranian Stephane <eranian@google.com>, linux-kernel@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, Dapeng Mi <dapeng1.mi@linux.intel.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Thanks for the fix, Zide! Verified on DMR, GNR, SPR, ICX, and SKX
hardware (MMIO/PCI multi-event stride, 64-bit upper-dword/umask ops,
PCU filter bands, GNR CMS, and IMC format/threshold fixes)

Tested-by: Chun-Tse Shao <ctshao@google.com>


On Tue, Dec 15, 2026 at 11:47=E2=80=AFAM Zide Chen <zide.chen@intel.com> wr=
ote:
>
> Prerequisites:
> - Patch 01 ("perf/x86/intel/uncore: Add Granite Rapids CMS PMU support")
>   was originally submitted as a standalone patch:
>   https://lore.kernel.org/linux-perf-users/20261013194005.96615-1-zide.ch=
en@intel.com/
>   It is included here as Patch 01 to avoid merge conflicts.
>
> Changes in v2 (no logical changes):
>
> - Included the Granite Rapids CMS PMU patch as Patch 01.
> - Split Patch 10 from v1 Patch 08 to cleanly separate dropping the
>   redundant SPR_UNCORE_PCI_COMMON_FORMAT() macro from dropping the PCI op=
s.
>   (Sashiko)
> - Addressed review feedback and cleanup across patches. (Sashiko, Dapeng)
> - Collected Reviewed-by tags from Dapeng Mi on Patches 02-06, 08-09,
>   11-12, 14, and on Patch 01 from Dapeng Mi and Ian Rogers.
>
> v1: https://lore.kernel.org/linux-perf-users/20261205032253.258646-1-zide=
.chen@intel.com/T/#t
>
> Zide Chen (14):
>   perf/x86/intel/uncore: Add Granite Rapids CMS PMU support
>   perf/x86/intel/uncore: Fix PCU filter band mask calculation
>   perf/x86/intel/uncore: Fix ICX UPI and M3UPI box control offset
>   perf/x86/intel/uncore: Replace CTL_OFFS8 box flag with type flag
>   perf/x86/intel/uncore: Fix DMR MMIO counter control stride
>   perf/x86/intel/uncore: Drop spr_uncore_mmio_ops for generic MMIO
>   perf/x86/intel/uncore: Fix SPR/EMR/GNR/SRF IMC and HBM event formats
>   perf/x86/intel/uncore: Program upper dword in generic ops
>   perf/x86/intel/uncore: Drop spr_uncore_pci_ops for generic PCI
>   perf/x86/intel/uncore: Drop redundant SPR_UNCORE_PCI_COMMON_FORMAT()
>   perf/x86/intel/uncore: Fix SKX/SNR/ICX PCI extended umask truncation
>   perf/x86/intel/uncore: Program SNR PCIe3 upper filter before enable
>   perf/x86/intel/uncore: Consolidate SKX, SNR and ICX PCI uncore ops
>   perf/x86/intel/uncore: Fix DMR IMC threshold field
>
>  arch/x86/events/intel/uncore.h           |  51 +++-
>  arch/x86/events/intel/uncore_discovery.c |  44 ++--
>  arch/x86/events/intel/uncore_discovery.h |  10 +-
>  arch/x86/events/intel/uncore_snbep.c     | 304 ++++++++++-------------
>  4 files changed, 209 insertions(+), 200 deletions(-)
>
> base-commit: 9ab83cacdf4ce4e00c2240dd2e748166f6132b89
>
> --
> 2.56.1
>
>
