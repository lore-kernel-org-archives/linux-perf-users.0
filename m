Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796184995;
	b=T2AeQ+/75TifMZTrSlnyxB9LPICh+UySwi9xCMIdf0RPkerUbBtPfSZUXUdsmOJfl0Kp
	 sfjGEd8tLUKmhIcNMndc8f9Pm4Ma7qZE2ewo5RRjHUzv1o56UUSb5sQuo3S7971CCL+mK
	 tYWCHkvo6GxohnnGnlyTxGR1MOCDK1I4d6BbAfIj3x9rBLX2vbs3C/iE8iDAXXp75Sowo
	 dCR8rCsYGP/C9mCXolE47E1p3kEH3i46vHTjrFS9UHUtFYMYjcxEqQeqON0Awouh6+/lh
	 3VOJXkR2Zeg8xTGwSkcsbS4WuLKl7iJAMjhOlyU41p2hhOxs5EWghJ1eXlyK7a7UIFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796184995;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=oB79/m/n0kV+//g0OOj5hsQ4vl1eefOEYs5Wahhb7mw=;
	b=RCMLoosigb9Z5Rxz22NBIuhKyn6znilkSPasIfy0CHk+ARB28X29pPYmlGGUjBd30DLe
	 Q/V1yByWjx0nbT+7Ld7CmSbIrakWWxTIttCtemYMiug8cvVHlZLEEfB1sOkV5ZMyMACL2
	 c5vz+9uUA8DotFtBSbUwyMhmrNU98WdKXx5jliUe3onxwicgfXnqhBH5sBGFfpgv3QktY
	 NzREAxSaQANhWrJ3eNHdbBnzJK3c1qfSVqsOOAwJoWwvQfF+B8H+XRhwcIN2ZpK8HmYzf
	 TtCHGNgz1XJBY8AQ/lOdu2TZ7Qx/BeGQ0DbM2fuowuFZMh2v7AcHXNGMLX5s2oAotCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YzcUkNfP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8884A606A31A
	for <linux-perf-users@vger.kernel.org>; Wed,  2 Dec 2026 04:16:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YzcUkNfP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 12B431F0089C
	for <linux-perf-users@vger.kernel.org>; Wed,  2 Dec 2026 04:16:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796184995;
	bh=oB79/m/n0kV+//g0OOj5hsQ4vl1eefOEYs5Wahhb7mw=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=YzcUkNfPgVr7obOA0MKTsCk3sGwIHsmLQNgQMeLw0hulihPvPC5z/wGjzMVVuEq9o
	 Aa0z3wyqoB1nwvHXWr62MGr6yNgZfFUWQ5FkNWyC/L+K97Fdf2rtNpYTjHPTh5DhQO
	 f6jQSx4op4p/c0MzupFlX34Qe5zLyR+k4VBV3GXTbA8A9b2V182qUCTh6vg59qz3fR
	 prZUfqVJd/Rkui1NYx9C8FzsEX+HRofrAWJwQFJ59jEDLLoykw9oDfQ+a74Gvt6Raz
	 +DJt3P1U+0TZqZftst/93Nyf2tfk5YvZZGxK0XC4HKD7kYPNZCWO9ig7blJX0mvUmP
	 7OVEch0yb9cCw==
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c521de65d01so74044266b.1
        for <linux-perf-users@vger.kernel.org>; Tue, 01 Dec 2026 20:16:35 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGSdlzkNVkNLf9D5/VBBaRivKI92HrPOnRsvnQHO0uxElfwVCmrlU06lgMR0i4hmVbA94flrn1sjhOomtJSULDk@vger.kernel.org
X-Gm-Message-State: APuU4Z+Qz0R1pP2ZCe2iHMZBDzfiM01c5zuvhBz0/1rD3nZgkHLbSGIu
	CfN2hBmGh11uHnW0O6Z6lyE34Tq6+n2yld83+F5fGim3G0+uPTwYe+5bbaRoQ4+lnhwlqvh7K3k
	+oKDsFQQ43mtaXs0njcnXTcran3CS6AU=
X-Received: by 2002:a17:906:9c84:b0:c44:16ad:c31d with SMTP id
 a640c23a62f3a-c513a3a720fmr3344393766b.4.1796184993950; Tue, 01 Dec 2026
 20:16:33 -0800 (PST)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20231107183605.409588-1-seanjc@google.com> <20231117103236.GI3818@noisy.programming.kicks-ass.net>
 <ZWaU3HZURCjms5DM@google.com> <20231129112019.GG30650@noisy.programming.kicks-ass.net>
 <awdnFkLVRkAglrXv@google.com> <aw91ptT1Pqk-61Sm@seanjc-mac.roam.internal>
In-Reply-To: <aw91ptT1Pqk-61Sm@seanjc-mac.roam.internal>
From: Yosry Ahmed <yosry@kernel.org>
Date: Tue, 1 Dec 2026 20:16:22 -0800
X-Gmail-Original-Message-ID: <CAO9r8zPbQbD5A1tg0SRwBnmHL5U9O4-EUqRXfmGSfQt4t0bPgQ@mail.gmail.com>
X-Gm-Features: Aa3M54pkOZUSD4rr1jYjs7vHxK6l_QVPM6WSM6OKOeG8a3TjpkS6IiGOd8F2pMU
Message-ID: <CAO9r8zPbQbD5A1tg0SRwBnmHL5U9O4-EUqRXfmGSfQt4t0bPgQ@mail.gmail.com>
Subject: Re: [PATCH] perf/x86: Don't enforce minimum period for KVM guest-only events
To: Sean Christopherson <seanjc@google.com>, Peter Zijlstra <peterz@infradead.org>
Cc: Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, 
	Thomas Gleixner <tglx@linutronix.de>, Borislav Petkov <bp@alien8.de>, 
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Like Xu <likexu@tencent.com>, Jim Mattson <jmattson@google.com>, 
	Mingwei Zhang <mizhang@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 5:34=E2=80=AFPM Sean Christopherson <seanjc@google.c=
om> wrote:
>
> On Wed, Nov 25, 2026, Yosry Ahmed wrote:
> > On Wed, Nov 29, 2023 at 12:20:19PM +0100, Peter Zijlstra wrote:
> > > On Tue, Nov 28, 2023 at 05:33:16PM -0800, Sean Christopherson wrote:
> > >
> > > > If programming a "period" of 1 puts the host at risk in some way, t=
hen I agree
> > > > that this is unsafe and we need a different solution.
> > >
> > > IIRC if you put in -1 on a Nehalem, you end up with an NMI-storm whic=
h
> > > wasn't trivial to recover from if at all (it's too long ago and I don=
't
> > > have ancient hardware like that anymore :/)
> > >
> > > > But if the worst case
> > > > scenario is non-determinstic or odd behavior from the guest's persp=
ective, then
> > > > that's the guest's problem (with the caveat that the guest might no=
t have accurate
> > > > Family/Model/Stepping data to make informed decisions).
> > >
> > > Things like bdm_limit_period() will cause odd behaviour IIRC, it does
> > > daft things like generate extra PEBS records on overflow and gives
> > > otherwise daft results for PDIR.
> > >
> > > glc_limit_period() lacks a useful comment :/
> >
> > Sorry for thread necromancy, but it seems like the discussion stopped
> > here and I'd like to get this fixed as I am observing the same failures
> > that Sean did.
> >
> > Basically, if KVM needs to program period=3D1 (guest counter is -1), pe=
rf
> > overwrites it to 2. After 1 event, the guest counter should overflow,
> > but the hardware counter doesn't, so there is no PMI. On the other hand=
,
> > KVM relies on the hardware PMIs to signal overflows while perf events
> > are counting.
> >
> > The overflow is then lost: when KVM pauses the event (e.g. to account
> > for an emulated instruction), it folds the perf count into its software
> > counter and restarts the event with a new period, so the late hardware
> > overflow never comes, and KVM only checks for wraps on its own emulated
> > counts.
> >
> > Sean's fix makes the problem go away on all CPU platforms, and Peter's
> > makes it go away on Skylake+ on Intel (with updated microcode) and all
> > AMD platforms. So I am mostly happy with both. It's worth noting that
> > the blast radius is smaller with Sean's fix as it only affects guest
> > events.
> >
> > A middle ground would be skipping the left < 2 clamp on exclude_host
> > events, but not the x86_pmu_limit_period() callback, which makes the
> > problem go away on slightly more CPUs than Peter's patch (I think
> > Sandy/Ivy Bridge, and Skylake on older microcode versions). This keeps
> > the *_limit_period() subtleties in place.
> >
> > All three versions seem to make the problem go away on AMD Turin.
> >
> > WDYT?
>
> If Peter's fix works, go with that.  I'm largely at the "I don't care" st=
age when
> it comes to the emulated vPMU.  The only reason I sent this patch is beca=
use of
> KVM's testcase for this exact edgecase.  In practice, the emulated vPMU c=
an't get
> anywhere near perfect, we can only make it suck less.

It works for most modern CPUs so I am happy with it. Peter, any preferences=
?
