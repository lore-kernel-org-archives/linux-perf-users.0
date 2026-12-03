Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796315267;
	b=kawWDrzGTHH5Fof9twa/pRRVQW496X5jQjHRld/n1Xc+ggRIZK/pWsKNiu8VYtaCTvht
	 bxqsby8h0nGFSOEIZDPiwpfgU1Qi0N9I91nX9At+NPzrs+8/JryJPJ1bRgNFTgxHpSarg
	 jeJH67CL2a5LC6Zbs9SF7rf4Z+MJfdUC3699y1MH9oDuJ1JNDFWI30ott/IIAVXG0FpHv
	 3nrNuMDWppSUVsVfc8/CVEhbZOXANRQsQxjmWqBS5hooMnAzAnAogfd2FBOUuG7zLewgo
	 AV6zJQTNv4fTEO+zhuT65Wtw27zM6Ya+WM/6oQZSsewWcownzK+/YyMKI2lG/EvA4NA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796315267;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=nyDpMW08dY8QgMmQ0R3quDb0MxYYIWaf4yGACtEC4C8=;
	b=rE98jW6vqCb3aRYrnX0Dea5Vjn6WLw9ODX2ipZhNRJz62rxQccXMBskDFvmE00wpAi6E
	 kTZnEgCvwY4Kewx4PUqOrVAfccnStGwK0WVaoPZ0MZXHC5OwJlothME5lNZKS4sWlp1+q
	 G8dL/6HP5/w9TqwfiEsRId5ZwcXvw1Ys8pWzt367E3uM5Cz6YVVB7Rw3LcEkMA2VQKHrl
	 3qHUwZBxPciryjXR3SuL3ix2LEEqaJ9Q8JmwYZb1F4zNa4j5Et3hcpyaruZrcXlx5cgG/
	 hOwpB/6GYmz5TSdOwJXFPjMitEedZR62+fsBxdE8a5dAFf0qn1zD2hndWR2JWA1DRBg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ALFooOBV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EF41606A330
	for <linux-perf-users@vger.kernel.org>; Thu,  3 Dec 2026 16:27:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EF41606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ALFooOBV
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c4cb6834eaaso5845966b.2
        for <linux-perf-users@vger.kernel.org>; Thu, 03 Dec 2026 08:27:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796315265; cv=none;
        d=google.com; s=arc-20260327;
        b=G6REitw0kIkqkO709fL8+t/d1gWLU36+PT9WlI/J0W2/XRqPZUn4579DHfELagle+x
         9u5pV/SLk1hVOoj1ZQufNdRAaCZ/6ZV9IVX8nmNuEpm5/MMyh3ZhNUIZr0FY1Jl354Ev
         EpsKcNWKrNp9hmMOG+emR3GtBx2vTReHwej8eNFGgyHXck+RkFVaO/UZZnwyodSBteCL
         Ja9AEY9EaZWiG+WVeqNxlemGMFxMIggUDS/epKK8RHPNtRXmg3NKdonXL6DGDy6+iY6n
         qVYjkBi7BpvapBVW5L+a3jBmEG6GghLm37LvECotHWcEPLyOqpmUXjteKackRzJ5QdV7
         uXig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=nyDpMW08dY8QgMmQ0R3quDb0MxYYIWaf4yGACtEC4C8=;
        fh=ySDLaPjb/C7/tb9TTkFjDd5qfCXb3ql3uE0aOLs90Oo=;
        b=pE9hSeq7/C7y+pxXgF//YyfXuZj7EDSqhb+oD7GwE0wxyKduhDwt6xx+TbSRTegqB3
         KeqwGYylWJjVtbnRnsTgfoSvOuUvGHVls4w6Ow/PHWeI/arJQWRJw8JKWph6iUTeNH53
         USZF3nVhGsQ/CbJzqwagxmpLCSS3wIfpaV7Ni9pTAV8RmWRjn14I2N3/5miRo2E34RdO
         iUNxFpGdQY76mYfyRdzLdFGE3hvh81t10VSKIckmwg3ldE1nbLGaFrRFjzhqtjk8mbgO
         8Y1C9ysiwjkwbGBlzRS5ZKPCPLzYavzNi3Xxvy4327GI+U/4pcw8qxm6loK+s7pQ8EA8
         lKcA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796315265; x=1796920065; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nyDpMW08dY8QgMmQ0R3quDb0MxYYIWaf4yGACtEC4C8=;
        b=ALFooOBVP/Ot6LK9cIoK2rW/c29DtFbd6tZuzJyKCJKXKBGBo1PSrhzh/y/+ypONKf
         mFOZW22t5dOAHVQhk4ietTqVUQXWWEluNmkspRIdbt4AD2R1aSyNz6mLb3HXno34xJxe
         UfpPAiWfZ3sciLgJP//Bj+N2JJ8QsfHALwVEraYenNIS0ZGubsbXE4JI2uXePPufGOCf
         OFP8flq0ruIJp5PPq9r/i0QHxg7YycfGHKoAUj9gWE172RndIrGcUhnIgpx369ltIAlF
         tNsdgFMoZ1Hd03H7tx6iBEU4XvLT3Z/VMc2CYPR74+3pQi5EsW8/TVUF2p59lIrs+AA1
         K2YQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796315265; x=1796920065;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nyDpMW08dY8QgMmQ0R3quDb0MxYYIWaf4yGACtEC4C8=;
        b=NmTITOGa5AiFCc4xoMFo2pJnfWo8OUKBowZHYo6sSa82oKINiz9D11cWYLwwBxMvL+
         YCBOzP71Nd7kKYMWMU6Qf9qIIjsT1WjBtbLqHNL/UUoeiGulEz5BO4bMdZku0EAWga7A
         DA3KC88UG4y6mFxuRBWNAod5CPlhtgrOQyq7ftbnHoF3QPhZMP5QeKuiZiD8dnz+1ber
         eR26TgOoW1OaFsLsYhT7faCWtE2F35nCC1cxZj36/M5dn0fUZWYV+2Uzmh9ghHnPWo9N
         2uqyPJobnviclkNE/ICRxWATz1ialB1QxRMggXBTFpLdDNZy4/MM/7lm32fxGJc6rG4G
         IGIA==
X-Forwarded-Encrypted: i=1; AL+hErE7WYSwhIm8mePK4RS13bjpSVxnHJjn8hYHSoHP9nqLgSL9BfFW2pLoaDIA9LMEM/0Gd75uqtFwAJCI2mbxPgu8@vger.kernel.org
X-Gm-Message-State: APuU4Z8YIYOHJerWmjYjrUEJXtlzqYOz+NBs6yllIf7Wuz/Dkc0zO56P
	ehfQ2dsOKrHnONfCG/HpXs2FgRDDztKHK4Nkd9abkbpYVc/RRnw0LBvW8kusflkx7ZqEIKE9y17
	Yq/MDUM0RrR9iHHrPTlasxTTf1gGRH1v17yHA2Elu
X-Gm-Gg: AZFdTZf7et3KQY2OXQDAMza3qMl0Z8mY9RG268h+ygpsIoFy2bVFs1j3nQ+umUvVSoX
	of/pe+cYeQ4FwMyBxErHiY5YlCiOJgfroLuzJziF9/kutXfF0qk0WoO7tYzmvHsE6Xpp329pU7s
	iPAky9BefLgN6THSbSZ+BjQWcdYUbrwFazZoIKT2NvqDsWQKxkH4zqsgQAEOM60bO1k7xveZyY3
	A5Ada62ZzgQMQp9Q+lPjVMr7aqMrkjmOXE0cd/J/Ks8ickeJuTG6WHd6GJNh8Ko7vdjuu128qKq
	8NPYTaf/cKJz7pbB/eaLp6WFpHeqP4ZpLfzvfhaeNoHxbyo52g8vlh1PWphcfdm/MhIVIPCXJKa
	gyu/iQg7U5wMU5WKmjuHgIMk5Ixj97AxPg/g1u+i1fKh2RWWJw8z2ga+TNbSn+Ys5cIsio0gc7I
	z0SlQbc3N33U2C45Gsz4DClzdnGlSL4PQEkQnPaOC6oONgwpyDTQaoefGYYl1rQU3gQLguWpwCX
	QdDv9naZSs=
X-Received: by 2002:a17:907:1c9c:b0:c49:df95:fd0 with SMTP id
 a640c23a62f3a-c519ac70721mr2620749566b.48.1796315264219; Thu, 03 Dec 2026
 08:27:44 -0800 (PST)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202023920.595207-1-jthoughton@google.com>
 <20261202023920.595207-11-jthoughton@google.com> <sashiko-outbox-244732@kernel.org>
In-Reply-To: <sashiko-outbox-244732@kernel.org>
From: James Houghton <jthoughton@google.com>
Date: Thu, 3 Dec 2026 11:27:07 -0500
X-Gm-Features: Aa3M54q5v25iyqE6HGG_Z5FXsu61Sks3hdjSG-mR1ZsGJbbu9E94uOG1_ZtVkVg
Message-ID: <CADrL8HVa6Xiae3+qgJ2qQ-m-JrEwY36RPzqiVMngtSpQjZxsDg@mail.gmail.com>
Subject: Re: [PATCH v2 10/12] uaccess: Refuse and warn in access_ok() when
 current->mm is NULL
To: sashiko-reviews@lists.linux.dev
Cc: Andrew Morton <akpm@linux-foundation.org>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Arnd Bergmann <arnd@arndb.de>, Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, 
	David Hildenbrand <david@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Madhavan Srinivasan <maddy@linux.ibm.com>, Chris Zankel <chris@zankel.net>, 
	Max Filippov <jcmvbkbc@gmail.com>, Dinh Nguyen <dinguyen@kernel.org>, 
	Simon Schuster <schuster.simon@siemens-energy.com>, David Sterba <dsterba@suse.com>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, 
	Matt Bobrowski <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, 
	bpf@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, kvm@vger.kernel.org, dsterba@suse.cz
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 9:53=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] perf: arm_brbe: false WARN and broken filtering in
>   filter_branch_privilege()
> --
>
> commit c51cfe7734b475135fde7076d5f8a8f55775551a
> Author: James Houghton <jthoughton@google.com>
>
> uaccess: Refuse and warn in access_ok() when current->mm is NULL
>
> This commit adds uaccess_without_mm() and updates access_ok() (and x86's
> clear_user()) to warn and fail when current->mm is NULL.
>
> > diff --git a/arch/arm64/include/asm/uaccess.h b/arch/arm64/include/asm/=
uaccess.h
> > index 9f5bd9c69c249..6ce7d0fe3bf9c 100644
> > --- a/arch/arm64/include/asm/uaccess.h
> > +++ b/arch/arm64/include/asm/uaccess.h
> > @@ -17,6 +17,7 @@
> >  #include <linux/bitops.h>
> >  #include <linux/kasan-checks.h>
> >  #include <linux/string.h>
> > +#include <linux/uaccess_mm.h>
> >
> >  #include <asm/asm-extable.h>
> >  #include <asm/cpufeature.h>
> > @@ -37,6 +38,9 @@ static inline int __access_ok(const void __user *ptr,=
 unsigned long size);
> >   */
> >  static inline int access_ok(const void __user *addr, unsigned long siz=
e)
> >  {
> > +     if (uaccess_without_mm())
> > +             return 0;
>
> [Severity: Medium]
> Does this cause a false WARN_ON_ONCE(!current->mm) and break branch
> privilege filtering in arm_brbe's filter_branch_privilege() when a PMU
> interrupt fires while current->mm is NULL?

This is right. I'll most likely go back to the v1 approach for this
series, so this won't be an issue. :)
