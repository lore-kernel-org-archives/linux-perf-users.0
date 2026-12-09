Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796838328;
	b=nfRq08R6rLh+IMQaDpVRWERm+SV8uYLCogPiNm7YrdWNzCwuxIXPQsUcpyS6Zmgso0y3
	 nlRWg74yE3aSgLJU0nTbsOHn7f8sqDOY7dwRAc0SDlki0Wl4NIqX+V/IPtTrjnP8UnaC/
	 AfJq85XE2LXzXsbQ/YdqgdC4q/DX4oURxPZT3f1CDy8T0fb7Dk8RL1hhky9nwYYjfYBiw
	 Qi276p6lP5erAAkjbc4ADrNeDx2c/KU5q300ThmCWNlZqCIbrpFEN4lp6hncutSCwl0XD
	 5DTRcCoz2p0iZqXfw8w0QmtcLJNtziMos78oWHTJpT4730goIWt3QMs64xTV+Gdeb4A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796838328;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Zu3sXaptHtvaoLsjuAd79iyS6OgjCr9QMnK8GQdmEfc=;
	b=2ZjLv9BNPb9Oh/hYDXJopan4ntyhsCe7mJq6bvJhsekpQbhGaTTKLLYXcrBKcN4HJNkS
	 IM/Mdc2IHlUx/sKhtWWAEXpilRfxdacjO51RkzKWWTmiI2/TUUlLSVyRLu75AbVwJbHZf
	 0aG/P1WNMetOsxVnBDto2t2hB39LlTAPxWW4GZHNMzhMItTFk4zsnc2wc5mnyxeJ9Scc8
	 9Ru2KROI8v+uGKB5swb+ysCe1Ck0dCSEAwWWigXosQt3339cEeQgsWr4/z9oPSRPMPgPs
	 4kgX/hDD/Bqf/kBVMGf7BRf8TtYFw/8E06i0F3Y0ZAt77ftDSL0pctX6Aq+x1BRWeWQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DgLu3uvx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EFFD606A327
	for <linux-perf-users@vger.kernel.org>; Wed,  9 Dec 2026 17:45:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EFFD606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DgLu3uvx
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c5198302d38so184381666b.0
        for <linux-perf-users@vger.kernel.org>; Wed, 09 Dec 2026 09:45:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796838327; cv=none;
        d=google.com; s=arc-20260327;
        b=m5aKB9sHXgZte5oWu4xxdlAu7Zmsr+xn88CJgb2Hqefc77HBX2k2qPwPFAxKr5ma8S
         EFBbLNbq3UZvX+F0QBVeDHR89GM2Slf16xzuHRs186vSCbYaVQ72mfY7pbubTDZI9bPT
         Yd1QOQz1jE6EfU1Ekq8cJJYqW9a2an9AZTk0wjGgIIjhsv7Dc4ZR5ImYQl41WUJMmW58
         bdbGhLpFRXxLX/J/xe2Y4QA9oNCnpSvVb117Wkm4jFVUFK93nGGjwHIBZ0L2OFbQdLBA
         ngEzXK6rFKhpCWKnDStg7JKRY8m8HdDYwlU/t5b0Qm8Ugeleq4iLnH+BVZArbyielyBC
         GA6A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Zu3sXaptHtvaoLsjuAd79iyS6OgjCr9QMnK8GQdmEfc=;
        fh=6i/2U+KLxp4yfA9X321eAtUI7waJMQFt6qwEv/s6+rs=;
        b=QDWKbZR1nFFLNaaBpElfxh1dAADNKsJbhu6pZQJ+yAcOm7HysAA63ns145KKR8LFgw
         ByWDwafHrOmH48aEx+xJ2CCYwzxfRHj/XsWz0bqTqEjWA21DOon1SmmBcLD9vlz00Jju
         yjWbfUenTi3VqhsVag3sgwKy5YY8ZpZtzNgasA1bCf8NNs/tio8UncSZB0asuc+4lA04
         rx39+FfvSj+1lw1y0pIxp6qRbH1A+DgQeltZ9tWCKz9mM8ljGdzqFfK3KCPnwVCQBHfb
         CI5Vz3n5T4DvziX66dsBLMS5Zyl9tonspwKOzIKZKpPxdmNUnbxBn58ntc9h5Me5qg0F
         MV2g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796838327; x=1797443127; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Zu3sXaptHtvaoLsjuAd79iyS6OgjCr9QMnK8GQdmEfc=;
        b=DgLu3uvx/zY5tswmc335rR69zzkqCpza3RJHg+2ZeRgI6eN34SYz/OewBB+DwrKyvU
         PONQpu7zb2VcoP+oRITN57OyvLopQl5O6xAA6x4jzPA2mwgiVHGZKc5EsYgc4cR/RQ70
         hoOgUT2Aq2h98bhf8dyaWn/PgkLRa+TBxEaUJevxEEgW8/HAyRvKzEIblAchSTX7M4CP
         KFJFAhJu1lZi32T2jtIFmfH6z7Dip9sR1fM7WWchAHG3iTOaWmpsly9UVQ8i7kPH1LGp
         yGYr2z2uf06llufZT5qNJDNQLlO5+kIguyXNL/JAxHnx7qgBE2dLskPAZEIgciBRwEXk
         H3KA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796838327; x=1797443127;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Zu3sXaptHtvaoLsjuAd79iyS6OgjCr9QMnK8GQdmEfc=;
        b=XPl0t9IBCn7asNN6UexbHRv+PQzVZleSdEgbahiAUKFdQwkvFuGEJ9AI8OQd/BCrLi
         6r+7tpbtI5mxw/h3uT/p3ApzX5i0HLXh7ox/Q+uNdTx4SggnsM+CB+0gquGZ1d4cks6q
         AFBwVCXiVzq82X7ZGZMjQ+RP35tjr1DnBAsOFNpoqlOuxgofUogxswabKQKDXSnthpyu
         w2tknAPM+9oXUSb55lzBuj+jfqgXsbc/ofrTXWfVe/qNYjGpTuJEMLSfCxaQ2sczpaFh
         pqTY3AGlu62VjR6RehtJTnP9pDMyINtkmFoc9iBEbqK2Ag1lKH0x7XLbAnC4QyP3aPva
         9Zcw==
X-Forwarded-Encrypted: i=1; AL+hErFbwPczp6tsrrka+b1j4BdSBjaWPUc5uOeOJg2NwmTukZM4WATOdq/EGr4rLugDZTB2o9wfukgzUU5uF6WzGYUY@vger.kernel.org
X-Gm-Message-State: AB4q+uEJqxMXjYPL3ieHwHRd++pmatUmTIlWWBtzqU86W18D5zswxtNh
	g7+8kpo8sVa9mWDKVSBvWqc8IfEdls40cius/d/r6b3fwrgqoVs6E7BPDgPtkEcmZQPPZGrL/SO
	EecyO/SL3L0rXl5BIan1XHtiQEfMOIVoQST8jqV4s
X-Gm-Gg: AZFdTZcKK+f/jzeEQN5sMyuhzMRd2Jde4SbfhWDJSgL3DIizF2Ds4lpEBEqO9fAbFY/
	AF0zgSzkUT5W1bZpJZf/MjFzGigRR0akpS9Xh2coUJU1S7UmT7FI7n16r4tDDWwykMuKCxeKlDW
	o4NRbwb6brLs8XCt+09S2qp3kGMfjOvzZIX48oH33OYUIfiEJ7XQSdJypcSYPLiIo5PAhyn5mT3
	VRGBlNE/MEN56seWNurFAZ/ewAo4nFMFe0WTCIJvUqG0SrF7ogqFVPM7Q/6aQAcJQgzhaylKyR0
	wqcEESiIxQPOUhwk1Rmw93g4H8NXVuOQw1W90zSFtVUqW8awwLuvjsitgSG+DSeHpGdedDEMFn3
	EmSQU5jS5TdX/Ryog5Zp5bzNE22OFvPewnbetEo5FCPk154aZMgf1sTNAWIxRCpZX7EADL4FMls
	dH+bNk9iRLBJCHRxPWyivvvQBpxaI6ZeYUzi0nOOkEKOtUom6yrP4Jy4EELGTMTe/QyAzu79bDl
	ZNLL8U0CtjC7Y1CoFvek2OIJPPlf6I3xA==
X-Received: by 2002:a17:907:eb06:b0:c55:8f9e:ad18 with SMTP id
 a640c23a62f3a-c55965bbc23mr187453266b.30.1796838326415; Wed, 09 Dec 2026
 09:45:26 -0800 (PST)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209163830.476066-1-jthoughton@google.com>
 <20261209163830.476066-9-jthoughton@google.com> <sashiko-outbox-259200@kernel.org>
In-Reply-To: <sashiko-outbox-259200@kernel.org>
From: James Houghton <jthoughton@google.com>
Date: Wed, 9 Dec 2026 12:44:49 -0500
X-Gm-Features: Aa3M54osf88nE0Xx-jlRmz2nZRSHosyDyhZ2PmU4mD82WaMsspTVdgxFVNFbaSY
Message-ID: <CADrL8HU2XkchWg3dVFi+H4AyZhQ7FVGA9nUKc4nbJ4xf4eV=VQ@mail.gmail.com>
Subject: Re: [PATCH v3 8/9] uaccess: Refuse and warn on more user accesses
 without an mm
To: sashiko-reviews@lists.linux.dev
Cc: Andrew Morton <akpm@linux-foundation.org>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Arnd Bergmann <arnd@arndb.de>, Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, 
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, David Laight <david.laight.linux@gmail.com>, 
	David Hildenbrand <david@kernel.org>, Chris Zankel <chris@zankel.net>, Max Filippov <jcmvbkbc@gmail.com>, 
	Dinh Nguyen <dinguyen@kernel.org>, Simon Schuster <schuster.simon@siemens-energy.com>, 
	David Sterba <dsterba@suse.com>, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, 
	Matt Bobrowski <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, 
	bpf@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, kvm@vger.kernel.org, dsterba@suse.cz
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 11:54=E2=80=AFAM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] uaccess: missing uaccess_without_mm() in iov_iter csum user copy
>   helpers
> --
>
> commit 8fcfcc51ba3a57d7c9ce7ad32ca5fdb886abcd66
> Author: James Houghton <jthoughton@google.com>
>
> uaccess: Refuse and warn on more user accesses without an mm
>
> This commit adds uaccess_without_mm() checks to strnlen_user(),
> check_zeroed_user(), and four iov_iter user copy helpers in lib/iov_iter.=
c
> so they warn and fail when current->mm is NULL.
>
> > diff --git a/lib/iov_iter.c b/lib/iov_iter.c
> > index 61055cce3f421..1738abf9a6131 100644
> > --- a/lib/iov_iter.c
> > +++ b/lib/iov_iter.c
> > @@ -204,6 +204,8 @@ static __always_inline
> >  size_t copy_to_user_iter_mc(void __user *iter_to, size_t progress,
> >                           size_t len, void *from, void *priv2)
> >  {
> > +     if (uaccess_without_mm())
> > +             return len;
> >       if (access_ok(iter_to, len)) {
> >               from +=3D progress;
> >               instrument_copy_to_user(iter_to, from, len);
> > @@ -277,6 +279,8 @@ static __always_inline
> >  size_t copy_from_user_iter_nocache(void __user *iter_from, size_t prog=
ress,
> >                                  size_t len, void *to, void *priv2)
> >  {
> > +     if (uaccess_without_mm())
> > +             return len;
> >       return copy_from_user_inatomic_nontemporal(to + progress, iter_fr=
om, len);
> >  }
> >
> > @@ -296,6 +300,8 @@ static __always_inline
> >  size_t copy_from_user_iter_flushcache(void __user *iter_from, size_t p=
rogress,
> >                                     size_t len, void *to, void *priv2)
> >  {
> > +     if (uaccess_without_mm())
> > +             return len;
> >       return copy_from_user_flushcache(to + progress, iter_from, len);
> >  }
> >
> > @@ -451,6 +457,8 @@ static __always_inline
> >  size_t zero_to_user_iter(void __user *iter_to, size_t progress,
> >                        size_t len, void *priv, void *priv2)
> >  {
> > +     if (uaccess_without_mm())
> > +             return len;
> >       return clear_user(iter_to, len);
> >  }
> >
>
> [Severity: Low]
> Should copy_to_user_iter_csum() in net/core/datagram.c and
> copy_from_user_iter_csum() in net/core/skbuff.c also check
> uaccess_without_mm()?

Yeah probably, but I'd prefer not to change net code unless I really
have to. I'll leave these untouched unless I get feedback otherwise.
