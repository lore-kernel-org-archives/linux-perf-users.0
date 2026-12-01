Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796165137;
	b=SgT85U4egxDRye0RuhP0Wn3rHN62Rd6OEPgEg2r4GWAo3YedVzVrMBYpVXDX7Ske/GYb
	 KbmKRDWi//6mKaGQWrl6Sjro2L8Mgwle31bgZlTqQccIvx4feVCldMU73pLmNnQm78wyI
	 Dln0b5BOc6MbKUDw7EAkeRLTtER34DW3+NOhNZVyP9SBRdos8ayKOUdJWjWzzrYUsFJVf
	 tVluSnBqMrCKsyqd0RkZJZoo7iYH/V6Cg1qim0AffGPjdVyYBa/V8aCOsNJsVSg9H6Mf7
	 yC76D4gVnaW8mp0Bhjky0cuqDbz58NvpI8za5y9PYEsTOwr2vRfi9afQXoY8ACD/hZg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796165137;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=AkZFYV5r5HmOLoOkVjiXDdjLHEYVu6j6aTXkB8Mozy0=;
	b=X3U5OmJgsVS19OCiQGj3EUE97UPvEIzaUPwBXlT4cS11NxInKJj9PpB9ormwhNdjNR+2
	 T5DgeIMMKaMz7VQ+NkcrXGBcBsyoPzwYrBCla+mNO/rVpyv2fh8C6sLVIKxN/ZgTFdnfQ
	 ufwa0D/DyfVS0lpE+/6KH0qEGNAdaVmg8RBcQp0S5WjcTY9zCnsHwreJtl3szz/Fm4MTh
	 /3UU3rh30xYHO2CJyi/Xn1524i/ku7mZXE/Tp/RCpMMmegzg2TL7BnowVVd18LuaJIeHK
	 Lx43e9Y0exk5QVy8qjfLTXhSqXfwc6JEaYlVmCnIJaD8mOEBSlFzCJHRpsPq2OntmQQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="a7fS/ri5";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8B42606A31A
	for <linux-perf-users@vger.kernel.org>; Tue,  1 Dec 2026 22:45:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8B42606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a7fS/ri5
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so11288310f8f.0
        for <linux-perf-users@vger.kernel.org>; Tue, 01 Dec 2026 14:45:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796165135; cv=none;
        d=google.com; s=arc-20260327;
        b=Usitz+DFeFYWIfMQxv9/DbUnEiHDi+Pk5Jr6i7B+dKfT5nHJ2J/TfcD0+/AY/7EoPu
         lLBoKEIZUY7/Y7QzF5Czcw/2krwJoSNuK/t8aznpLvQfRmavWyZgU32QBLhPSQBi+I8v
         kOG/k7lIGYMtZf0i30mnvLflK73ZuTeuvtAMyo/VdyEdcabtffs3ckAIW9uPJRJB0iaw
         C0dC3zVAbPXVa0WJB4P3HftYDPnvkloadExdgIHBRGCSEKXOWuhQKepCzbtFM9Cqep9v
         0+Y1LXUqnxpFEPP2rbpe+aUDu/cbb7KKgtQgo4LHcUqG1624XiXZKevKllUcqqcsIRf4
         e1kg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=AkZFYV5r5HmOLoOkVjiXDdjLHEYVu6j6aTXkB8Mozy0=;
        fh=nK4GVmK2a5lQuktrzxIaRkDf655za/R3CZXb9LV3uuQ=;
        b=E8Tk9XWTgKVhhvzsfeqkeWbxCQkzVr54so+//Q0z/BQrvFmY+HY4bvTOVYM7SQ24B2
         MrnYAR2+8y3ENrThVSVrIpGwc4GpcmJ6oHk0wg5JoVwic6+IzaedWfVDRgXMQZR2LzlZ
         4pq3OVzi/gkRSUiEZnTmKljIQ9nzDt+7MJbP0BOvh7/IOQio3SJrROzoUW7JWZe65agZ
         2wVC2Xp8H7oKVRpc2Yl3dkBLnF2MrEW+NHBknBGzFtFi5zQA+oBde5Kym7hpkTzupB6/
         o6lx+gt3kwVxBcMvck6Wu6bW+s6Y637Z8RsIgzKt+kYA67//hD5vF8Rn5aVx0gapzAUZ
         K1Kw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796165135; x=1796769935; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AkZFYV5r5HmOLoOkVjiXDdjLHEYVu6j6aTXkB8Mozy0=;
        b=a7fS/ri58qiNHDLfarEHsfeGOv4ucfTY8fbWSm2Hlsz7svnv/7hK5R+6F3J6GQGAgP
         IeFM2aLwkIdNEcPpNW5SsyC4LcH+Vm8oxsCT9QKOpI7MAg1aCqrF6bvM7MrG3lk9/LzM
         eo7gPE8jbzKspsih6PPgyO54JqKLhy1pgUm6CL4gBxWtRf0qJbe4J1hmuEmkF+Aihc/X
         xNEdhzuIQZ9zYaGcPowBRrZbMived8WCn2xgRKZBWmNRuFKiLOswiqAb1njXMyvRii4K
         hJ+wR78KXeZx50IxkumomzMSvHbY6Fe8HQNE6Flo+uTIIaUX8x0O9d1mAL9j9GO+6qiK
         2kiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796165135; x=1796769935;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AkZFYV5r5HmOLoOkVjiXDdjLHEYVu6j6aTXkB8Mozy0=;
        b=OUnXNFV4RSKV+CJFcurpW3gHsasNKw6qbAG6aqx0WK6e47POPrA34aKF/FCuMtuRrK
         Yi9eelx2LMLL/pZtARh1wznocpjaqRAocOPGObKPIU8T8XtpvOqGVaMUSnqsrhIyfadt
         xKAupvxzjr9RZuEYPVMHGhP4SnVILQMKX7MYlElGNyYFqd7CwTby2U3lghgB4v2o/OVK
         fBVmF6g6FoCkFykNpEKv1KeIVVpwfeDExG4xUHaqs9G0fOlt/uZwRXO5AEd+0lzsiU5B
         KL03WVyJXfAKZvm4mCM6qvGAz4WWzI7LSh/QVzE1cdjHb9G1iqPvstOW++Xx0vP9vjh0
         B3lw==
X-Forwarded-Encrypted: i=1; AL+hErHV1Txuh4XhyejHxCz9odR0h8l5AlGVWE/6y3MNX6uE0nJVqQ7yTdd0Zw+oZjPkN5YjpUcEcsJlVVP0w5L7c9ml@vger.kernel.org
X-Gm-Message-State: APuU4Z9LFpUYjwlJDV8K5iZFAvGK8wG73j0ulzeB3IT850WW4NsdtdZd
	Usqj58V4/WNJ4DsDttdRAZ4MtrGcNbQdVl3YItN7uId3RB9LphWkUZEcLcfFxpdX3vaUdFVLj0H
	+MY9260qBpRNJWP7IJDJ4F9WKo6mPSdY=
X-Gm-Gg: AZFdTZdoHwUQR85wFczOBzmFFXjXhdUtwNlDKpFIXoyAAMmcMw8w1QWF05n+JuU+xqs
	hXdfRrrAlRwV2ucUWNGSmvC7CxMa6IMGKpX8Opr51S7nhvTYf2xhu5BD0dbDyHMhWtNL/qBNw8M
	6yUHyAjt3AxHxHxfEOE0ztTzu6zATjcssI2P7M+uiGY9H7uBg8UCIDQNiDMhPCLh+NlhhSH5JNb
	1G2nmhRJ6+giaaCnul1VtMoDVZVw8QrVAp9RGvxZQyWeVYS7aIwWw9YI3B/CPNOcYCCRAfzuO1t
	4Ff71RGkYEMg85/JqyH+GnVLSzmcwErRTIrUn0zp97YgeqDtaiLnHQcMUcN3Y3b/YTv/tUtBnAX
	mNZLCAnhAy4Z1dWOpVQTzbLKug32pHN8XpZWR5c2AeYccGTW0oq5Ga8eOnO3wLcBZtDmhyYCWwu
	s+/UFA0nMDn7Bz3QJMh90e0anT2PW7kw6liQ==
X-Received: by 2002:a05:6000:4b15:b0:48d:df08:307c with SMTP id
 ffacd0b85a97d-4abb8ac0d92mr65897029f8f.44.1796165135027; Tue, 01 Dec 2026
 14:45:35 -0800 (PST)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261023124157.75524-1-puranjay@kernel.org> <0f97689d-fdec-4cf4-b6ca-4365aced16d6@amd.com>
 <CAEf4BzaPDnopvSoS=AwN-gNPdzD0Bs4PvVPP+qCrdBFQ8CyJsg@mail.gmail.com> <664ee2ad-d11b-42d6-bc9f-85f88b5e6f32@amd.com>
In-Reply-To: <664ee2ad-d11b-42d6-bc9f-85f88b5e6f32@amd.com>
From: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Date: Tue, 1 Dec 2026 15:45:21 -0700
X-Gm-Features: Aa3M54o22p9LGkuRgi1KRvDRvBOztHcXBLRzomKl6-BA2e4EO-TnJJaJxWLmHZk
Message-ID: <CAEf4BzaBfGVoPqZg6pFu7GAte5cGrVR=Xj1m4wB-VBOz2g0Hug@mail.gmail.com>
Subject: Re: [PATCH] perf/x86/amd/lbr: Freeze LBR on PMI only when kernel
 branches are recorded
To: Ravi Bangoria <ravi.bangoria@amd.com>
Cc: Puranjay Mohan <puranjay@kernel.org>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, Thomas Gleixner <tglx@kernel.org>, Borislav Petkov <bp@alien8.de>, 
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	"H. Peter Anvin" <hpa@zytor.com>, Andrii Nakryiko <andrii@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Nov 18, 2026 at 9:42=E2=80=AFPM Ravi Bangoria <ravi.bangoria@amd.co=
m> wrote:
>
> On 19-Nov-26 5:35 AM, Andrii Nakryiko wrote:
> > On Fri, Nov 13, 2026 at 7:48=E2=80=AFPM Ravi Bangoria <ravi.bangoria@am=
d.com> wrote:
> >>
> >> On 23-Oct-26 6:11 PM, Puranjay Mohan wrote:
> >>> On CPUs with X86_FEATURE_AMD_LBR_PMC_FREEZE the LBR is always frozen =
on
> >>> PMI, so the branch stack ends before the IP and callchain, which are
> >>> taken when the NMI is delivered. IBS rejects branch-stack events, so
> >>> there is no precise alternative.
> >>>
> >>> The freeze only keeps the PMI handler's branches out of the stack, wh=
ich
> >>> matters only when branches into the kernel are recorded; without it t=
he
> >>> stack fills with the handler's own branches. A user-only filter does =
not
> >>> record them, and parts without the feature are never frozen (see comm=
it
> >>> 598c2fafc06f ("perf/x86/amd/lbr: Use freeze based on availability")).
> >>>
> >>> Freeze unless the value written to LBR_SELECT, which is shared by all
> >>> events on the CPU, suppresses branches into the kernel.
> >>>
> >>> With perf record -e ex_ret_brn_tkn:u -j any,u on a Zen 5 part running
> >>> CPython, the function of the sampled IP differs from the function of
> >>> LBR[0].to in 84.3% of samples with the freeze and in 0.1% without it.
> >>>
> >>> Signed-off-by: Puranjay Mohan <puranjay@kernel.org>
> >>
> >> Reviewed-by: Ravi Bangoria <ravi.bangoria@amd.com>
> >>
> >
> > Thanks, Ravi!
> >
> > Do I understand correctly (from [0]) that we'll just stick to this
> > patch and there is nothing from Puranjay's side to follow up on?
> > Thanks!
> >
> >   [0] https://lore.kernel.org/all/5cf60aaf-2ee4-482f-9054-dff823710431@=
amd.com/
>
> That's right.
>

gentle ping, as far as I understand it hasn't been applied, is that
right? Before backporting internally it would be good to know that
this will go in in this form and shape. thanks!

> Ravi
