Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796224742;
	b=sb7deRVKW8I26RdNGxXN+Q9fph7a5BNsloEp4e2TAWiXJU8YT5jTJ3xYDkzR+Uo7Jbyq
	 Y6oJR28ctiTnV3ahj9u4hW+CqcoqPs3A7LNM2Md7Ng00yVv7SzcF2da2uF+wDUD/2xkHL
	 2kP1wb3jYWhR81b8GsIYNflvpJSUn7hbsus98pUlYQbswnyQi9XPHc0/FGvj11SHXYtpc
	 UMt8fml/MN7oDOLradFwHIC5xedIPr9ozo3X1L+C+ilejPK30mUcTMzwuvvN8iWss7H+Z
	 e0J3AALxCuBVk7cNRfMoi5uXPnqg5DFe0E8eGUiJIL59IJKkG++JveJu8mG2Yu4putA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796224742;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:cc:Subject:In-Reply-To:Message-ID:
	 References:MIME-Version:Content-Type;
	bh=foF/0p3TSfCJr4vd9Rd8ObvGLs3/EpdO5JhFzKSVywA=;
	b=IIbzltMf86biGaTtvVq+sp36K//s9R8XN3sNnckfg2XFpIpjicVRNMW+pmB2x2GEvA1O
	 QBV+hz6JoOp5oxSSpJYxLI7m6imriVrQn2USmt3qZk54EDH0HVUPlIWytc+6LjBG+fnAR
	 n8y5Zqcs4K1feonLZdd/m3x9KGUK5YCIlPcih+iAkHbjT6q9qyvDIe7sUE/7H9jUrA4rI
	 7+7xGAFyhluoXHCYYnSa8c3VJLgNpJ+4ktIUj/RN6PpX71QmWahlHLrFlexHJtni4zEBN
	 GDOq1RxrbuZ6FQHXIqib3v3kaeKdzLP9CRHsbWMk/0529QqEchlnSCkixyLNcDGp9nA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=maine.edu;
	spf=pass smtp.mailfrom=maine.edu;
	dkim=pass header.d=maine.edu header.i=@maine.edu header.a=rsa-sha256 header.s=google header.b="KBLz/6Wv";
	arc=none smtp.remote-ip=209.85.219.42
Received: from mail-qv1-f42.google.com (mail-qv1-f42.google.com [209.85.219.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CA83606A33D
	for <linux-perf-users@vger.kernel.org>; Wed,  2 Dec 2026 15:19:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CA83606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=maine.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=maine.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=maine.edu header.i=@maine.edu header.a=rsa-sha256 header.s=google header.b=KBLz/6Wv
Received: by mail-qv1-f42.google.com with SMTP id 6a1803df08f44-9217800e7f3so75210796d6.0
        for <linux-perf-users@vger.kernel.org>; Wed, 02 Dec 2026 07:19:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=maine.edu; s=google; t=1796224740; x=1796829540; darn=vger.kernel.org;
        h=content-type:mime-version:references:message-id:in-reply-to:subject
         :cc:to:date:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=foF/0p3TSfCJr4vd9Rd8ObvGLs3/EpdO5JhFzKSVywA=;
        b=KBLz/6WvCvcWLZ1tmVsm2i9Kvkm9NJvpIjfjJg9G/yfutFIxB4OEdv+BE9kIA3Avco
         BVu6o3YSsPg0SABOU3aVgblESe2FQWz4M0tHcWHATdN5bgvlm4rvpMZKoq/VyGb1kePd
         6Vq2DqxdirV+5co53d6gJn9ggiAULGsqJHrds=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796224740; x=1796829540;
        h=content-type:mime-version:references:message-id:in-reply-to:subject
         :cc:to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=foF/0p3TSfCJr4vd9Rd8ObvGLs3/EpdO5JhFzKSVywA=;
        b=KjmRrNohJDp4m1+XfDYfI0HOT8uNVP+jIVC7ewmu+pBQD+F5eLLfJ/0nsgpvL/NxjD
         uzaHiwJdSTTpEIA8s0EvkcAPUGeS6wRDWk4o+N/hFmCb3uWgT8VvMSvc1OeqP8QUzcRx
         BIMA/NHAnLxRATGQMnLW1YufTcYKLXnbyGkl93LiJNgXp9hwt3vBtUrnZdu8rDVI3qfk
         oL9gKH20ziYFdDWlNfB7xCaNuZRmyLs9BnhkkIeY+1bLVQYweNtZyazM3FuLWR1ZMlPc
         u/XmJ9c3QR7FDOnkD9nnw0Zr9jnbShqHjuzOT6fq5ihFvaN+tdJbCA+XtPNbIKKV67nt
         f/jQ==
X-Forwarded-Encrypted: i=1; AL+hErG+68u9AG1XN+eZd5UxXTi0f3p9dld6YsxdtVpYHzKeDkzw/E8mUM4DVTRItneHw1RPd2zMXxfVGjwdXprdNyQs@vger.kernel.org
X-Gm-Message-State: APuU4Z+ldRrMdXxs9coJF/5hPT8vx8MidYHoq9Hq9SvGTJBJjZukUWft
	ig/oGdYRi+XB6XDnTYNmBECG/I3ujO5YixFQE/3oBnihWcyUmtDZWifeNczkLecphA==
X-Gm-Gg: AZFdTZfDyRwtmx9/Bbc+ag0koI3lqd0s2+9mYxqu+k5cPWBjXGEP8wWKE+Z4JCt7LkI
	Un01WXeufdAQKJAZSoGdT7idmR9H03oq/xvMAgMCA5tcmxOy8DFNzjCiwCyQ4lHjGekHKwl+DgC
	ef9QfgbDoUpq3Fqy1Z49kjou+7qqomF/zSKPIS/svIa3znRNl8/dIbiLV+sLdFhzfitQH21RWfZ
	UB5sozbbI+JGLnfPK8722+d6VLtq8YJrfa036BXfRhrjeNnCn45w9fg9Vymvj32RIFFOvgDIeLe
	9Pc7o8YR4J2z9tdut+jP7hVPXVeMlGakPdaFAg2haLcRa4kXnOOPw5QHki9C1ECLq2EEai5bxgQ
	I5BdKuLm9zKZje0BqPbeaWrqhF+o1pSHMR2cWH/rOhXuPP4ZXE+MD80drGb51sWktOr+AdzCAkn
	W8tniD2JaMdTKcTn+YZhb2eRF5vh+gimuJ9ex+/Dt7yFzFZRO0cax1iLC0C8nKwH9zOqzBvA8UE
	FLpt0nehdN55k+Aofxff41O3+5+1rColhP3h7J/NqJ8HQGbjTXRmA8Rvd03NI7g6Vu4E5Wt6g8h
	TE3HXg7Trk5ZZRWT84aM35bcm7hw12UpZQDP16OsIHSdCl5BgvK3FtrdCmUGVE5Fx8iLkdobd98
	l
X-Received: by 2002:a05:620a:45a4:b0:947:1d0a:c89c with SMTP id af79cd13be357-949bab49f43mr7393893485a.56.1796224739893;
        Wed, 02 Dec 2026 07:18:59 -0800 (PST)
Received: from [192.168.8.146] (weaver.eece.maine.edu. [130.111.218.23])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb4481c2sm3083279785a.43.2026.12.02.07.18.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 07:18:59 -0800 (PST)
From: Vince Weaver <vincent.weaver@maine.edu>
X-Google-Original-From: Vince Weaver <vince@maine.edu>
Date: Wed, 2 Dec 2026 10:18:58 -0500 (EST)
To: "Mi, Dapeng" <dapeng1.mi@linux.intel.com>
cc: Ian Rogers <irogers@google.com>, Peter Zijlstra <peterz@infradead.org>, 
    x86@kernel.org, Vince Weaver <vincent.weaver@maine.edu>, 
    "Liang, Kan" <kan.liang@linux.intel.com>, linux-perf-users@vger.kernel.org, 
    Stephane Eranian <eranian@google.com>
Subject: Re: perf_event: avoiding gpf on rdpmc for top-down-events on
 hybrid
In-Reply-To: <756915ef-0bf3-4142-8add-cc89d0b4c9b7@linux.intel.com>
Message-ID: <5bbd0836-1863-6b89-261a-89d03c518c4f@maine.edu>
References: <b0b0ae91-785e-64f6-348a-ca6edd448b74@maine.edu> <CAP-5=fVivxz-TPVap6-+6U=ueU9W9fdZSH3w5F7e-h=uN--8kA@mail.gmail.com> <CAP-5=fVa14Y+0a=nrxo85uEOHfiEJRbQXt6fOV7E3dQJDf4fdQ@mail.gmail.com> <2c759cfb-41b2-6f50-e893-1545a965d106@maine.edu>
 <CAP-5=fXHgzhp6=xrVi1GK6gO_dtVAAStK__eKKoaAvvge4oNow@mail.gmail.com> <CAP-5=fWYfMe8y-xcZkkEnppA11+H0r33Xnn0Mn2d4_y3dortmQ@mail.gmail.com> <20250617181738.GD1613376@noisy.programming.kicks-ass.net> <CAP-5=fUbEuwHKOAJhvgHbbfg_f=KcED=9a94ra++cPbNLJP5BQ@mail.gmail.com>
 <20250618084522.GE1613376@noisy.programming.kicks-ass.net> <569b3882-5862-4f6f-96b7-302910e2cf4e@linux.intel.com> <CAP-5=fUq_t1Rp11gsxZVvxRh0jKFk8gKtZC92uGWBECDSaHgzA@mail.gmail.com> <756915ef-0bf3-4142-8add-cc89d0b4c9b7@linux.intel.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="8323329-1657946447-1796224739=:1125623"

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--8323329-1657946447-1796224739=:1125623
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8BIT

On Tue, 1 Dec 2026, Mi, Dapeng wrote:

> 
> On 12/1/2026 2:39 AM, Ian Rogers wrote:
> > On Wed, Nov 4, 2026 at 10:17 PM Mi, Dapeng <dapeng1.mi@linux.intel.com> wrote:
> I don't see there is a good way to fix or work around the issue from kernel
> space. We could still have to fix the issue from user space. An way to fix
> this issue (what AI suggests) could be to register an rseq critical section
> around the index load and the rdpmc instruction, then if migration happens
> in the critical section, then rdpmc index would be retrieved from the new cpu.

just want to add this isn't a theoretical AI thing, but this is actually 
how we currently have to implement Intel Topdown (using rseq) in the PAPI 
performance library because otherwise programs being monitored will GPF on 
intel hybrid e/p core systems.

It would be nice if the kernel could handle this but we'll probably have 
to maintain the rseq code for a while no matter what.

You might say, well shouldn't you be working on this in the kernel libperf 
and just use that from PAPI, but unfortunately there's a license 
incompatability (BSD vs GPLv2) so annoyingly we have to essentially 
clean-room re-implement any useful stuff from libperf ourself if we want 
to include it with PAPI.

Vince
--8323329-1657946447-1796224739=:1125623--
