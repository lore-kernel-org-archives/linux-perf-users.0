Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.160.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797514814;
	b=UgO9QBFFlC/n17wTV9Y6NErNQwmKUy4k+Ak7yhVwi5Tzh6rsZECeOEiHzga0+1IwAvoa
	 pe77kyXusUhL/+pVUX/PTw8+C+h/uvULonDlOLsoss9xDjwfbh8hc2MQZMHUsD9iNcTOm
	 PpnDCaKniq3hFDn/9fNGvTWRwcKAz0Z7WGxqB+TaLDuC97+zEwnBMuJLiRldKF0PijCv6
	 MghjjAlSsfyfF5hKmkZoKug8SAIrRN9c6TtYJafeXcYX/hov/YDUJG73SdGE1PtZmU/S4
	 RvYrtMYcEGrtgpPtpBEWGz0iDQjp44zJtw3Eyu18DT2baO+odKtG3tQ81/qwLyxahtw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514814;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=53pB1k/ZtUufulsRlyjjtt1PsY6sYUcGFDecKISQxbg=;
	b=K9K6VN2fGqIlN+vzt3ktGo+z0aFRJ/dcu3ISdokttvP6IZEd6P26MI/irZ2DRJhnAcZS
	 D+9hUV80W4JtjXrguYbAVxuLR8Btd8J2hNso8C88ckcEkVuLw7EVJPZWrdLxWWRUSsuFs
	 dqJuKvcYOWS97mYFSCqOQ+0ncsLXxmtUtD0jVeK8rAPU84VJkM0HvEj1gI6d442kZewoS
	 uXtLYc6EIqVoSlGcUn+NlZVEEFkUW2cquhsCcTf2WU8BzF4ESoUrprq6ESiSjCc4a0IHT
	 oF1K4CACQd6s50SUhlMPP4XuEnVpvg7jUZzXTBscGZqFQZ0e2l8f2wnePGhD7uM91Bg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PzDw0G0K;
	arc=fail smtp.remote-ip=209.85.160.182
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68312606A32D
	for <linux-perf-users@vger.kernel.org>; Thu, 17 Dec 2026 13:40:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68312606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PzDw0G0K
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-560369c1dbbso272981cf.1
        for <linux-perf-users@vger.kernel.org>; Thu, 17 Dec 2026 05:40:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797514813; cv=none;
        d=google.com; s=arc-20260327;
        b=h14MKqiaXokvp5z6svjwpAktb4bU/VYFILItVFPRRjdRsy/M3Aa90j0DVGQ9ZoGr8H
         zbK/p5hPxfCNfDfYjF4aeOCstwZsI09EMqzGtTgItsSZ5yWkb9uLe3iYIOeP5is+0yrW
         P2KkgIxspZAgGaTtCoOnFStvAo6ZenfJUUK1mRI1P5kiThKKQFA21laup39DGwObdh1A
         0X2Gi4CCzu22+Cx/BYxEXP25GlHQmemfFIo+hmU6zjxtNJ+JdZ835H0pvqUEBZvP5PuA
         5pij7Ti9Oy58oI1MOO8iz4EUhNegYeieCJON4VBEMWRCCqsRH99SQFeTPk6CLtuFue1U
         8hLw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=53pB1k/ZtUufulsRlyjjtt1PsY6sYUcGFDecKISQxbg=;
        fh=4uikmWeXKEdtQO85upucb/lI3KeZYuIpyeLPEVQiMr4=;
        b=E7/1z662rjEf3fm7omW1auo1juZAZIdRAUD66qxyYSw7XMiK1gkTaOTCIitZCLJSsq
         RjTzGgdy+DyrhlXV8ldbXKs90oZDavcQGjLEfxf2WBwu174YZYmfr9iEcWXAhHRZ/wT9
         y5I1CBuhX5bQ4uHg2oZ+kw4X3CihAKeYOiJldwokEutBeq0M2RZcVkw0Cw8W2ha9Y6Sf
         kIt5479HuY8fTsgSlYugqMlaa0M9toxalcO2gD5VJoMfmDf+TW3XcOIABtF9o2Y2eieG
         icqd5N9VnhK83cLYpKvfCq+6n/TPGmZczGwlBTkSnS94RKKBsRtHF3VJJfRaIbV7JEO/
         OiiA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797514813; x=1798119613; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=53pB1k/ZtUufulsRlyjjtt1PsY6sYUcGFDecKISQxbg=;
        b=PzDw0G0KUYS2ZoqUaSFBpIOgtuc03dO79PYcs/nLtvIGuRwvL0Ov3hLUcJVLarxve6
         mbX1icl+OPuqt3OjfRxj2d/Z8hEYuaCtPZ+O98Xaq7cdEC72wsEcca8grDyz028/LLpg
         3K5Uz67WW6Nuk4eT+2oE+L7QBboHecSWvP/iDCFAQnHNRPjPYrhhU19dfFHXZR/osaNL
         tSUp9gF22M/u2dguZoNPmfiL7WpBrYo+VQVxI7vWcBZHc+Uaa1K1CrRa5JDMncTJsgIc
         up5UaZqvXEFCtUfuxa6pMFyUXH9urjxGZsnvCWudL0/U+2yR7uNJbS5yYzblLXSg045V
         sGlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797514813; x=1798119613;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=53pB1k/ZtUufulsRlyjjtt1PsY6sYUcGFDecKISQxbg=;
        b=lVbqHAiv09R0BKzHoaT7+0a/FFlGxua85YqFBFiT/F+3UOXr9drvwGPSD3q19JIZuU
         l24HkMDVtBYEwVKtVoSm1zGg/buc56ePslYP7n+yWOan2L5vkoYriKUMtiZYrMxwYJ/Y
         s5PhnPoICYxAVgDd2Cx2pxG3Qu8iafd8tgtiIiPcQCKFEX9gARe6S03yWA/fwpJNW5lO
         rehE6Iwoyo6WWU0X5QAibeq/cD2dP8KNrCFvCPknulGbaXTn+6SAm3o7qXvCQaDDKIJ6
         Ldqnnvn8JvlxqYTrGLFEk0aFTpXqwKooU/JdfCI1ZCQ0AD7vS/4edIhl48+64L9ykh3f
         UV5w==
X-Forwarded-Encrypted: i=1; AL+hErFqWAHr3Dm/++XDhgTZp0yn7p9UK8yUZcYGeUEi0l31rpvC4kD0ZHkhsDDM7Uhh3pk7ytajXP00UcBtAjsFTPqi@vger.kernel.org
X-Gm-Message-State: AB4q+uGaXv3PtG7ggqFPJO941v4/hKtwbvvxeA6s/cTOQLyh///yvB+2
	y/hY+VXJvDBuGqqfyF/UhjFmPIRH7QQJcVALReQJQAFQTAgiPU0u0Pz87JoF/yG8SHTOZxJQFAg
	VFVNwGeGMyiK2u+TyFBLeGT/Wx99j9Knl9tRsoOB6
X-Gm-Gg: AZFdTZePqoe/40uxtDG7+Ad9wNMjY0xyvLu5FKqaHhZjKzl0vT9AegukIFxKvY2A3w7
	iLQ1/OWWGCsMJf2bJp3TgLVxnC1bY7WuxvzQjShKurT7QZMrGYrK3KOJ9TJceyXe6sF5UHzAvDA
	5zMMbVkn/1NjmBTokotoqA9Envv68fFqEbmTXrbaAwMPIKBub3Qq9PCPIdkemi3ox/Wl/d5GRm0
	HboVTmwuFKzPSYEYPNJiyY1+PFc1shTFEjWv/OO2+L7qKVBA6NpGm48QjgGnkKjF1B4vXsrilv+
	z9H271dNI7QRyLKzVCwx8Q5DdYhW0uq4d59Bn4mttzncr7OGM7e8DKfNjuWggLKR2ntZ4qXMkv8
	OvAo/Fwt2osOZMyjYTJrtrjelE7j/mJLpRnluJvOmMoRQk7mFznrCw5lNug==
X-Received: by 2002:a05:622a:5c10:b0:535:84ef:2e26 with SMTP id
 d75a77b69052e-5604a199a65mr11601241cf.7.1797514812594; Thu, 17 Dec 2026
 05:40:12 -0800 (PST)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217054630.1711222-1-irogers@google.com> <20261217055133.GEayN4ZdkTCAC1MWe_@fat_crate.local>
 <CAP-5=fUxp5agPgMuumbrLWMpNMTJ=0ZTpnMgUjajGhr_rXQiBg@mail.gmail.com> <ayOpryzAxxqZVnWa@J2N7QTR9R3.cambridge.arm.com>
In-Reply-To: <ayOpryzAxxqZVnWa@J2N7QTR9R3.cambridge.arm.com>
From: Ian Rogers <irogers@google.com>
Date: Thu, 17 Dec 2026 05:39:59 -0800
X-Gm-Features: Aa3M54q_IzCpwNPkkOYKe36jdV9YwGkMFADHtbKF2CdA2RIavb7Oka27OicZ_io
Message-ID: <CAP-5=fX4vh-Y_7MY1++avQPveJhT-+qQu9HiEGDid6M3EfPSkw@mail.gmail.com>
Subject: Re: [RFC PATCH v6 00/15] unwind_user: Minimal DWARF CFI user-space unwinding
To: Mark Rutland <mark.rutland@arm.com>
Cc: Borislav Petkov <bp@alien8.de>, linux-kernel@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, jremus@linux.ibm.com, rostedt@goodmis.org, 
	jpoimboe@kernel.org, peterz@infradead.org, mingo@redhat.com, tglx@kernel.org, 
	dave.hansen@linux.intel.com, x86@kernel.org, hpa@zytor.com, 
	catalin.marinas@arm.com, will@kernel.org, 
	linux-arm-kernel@lists.infradead.org, pjw@kernel.org, palmer@dabbelt.com, 
	aou@eecs.berkeley.edu, alex@ghiti.fr, linux-riscv@lists.infradead.org, 
	hca@linux.ibm.com, gor@linux.ibm.com, agordeev@linux.ibm.com, 
	borntraeger@linux.ibm.com, svens@linux.ibm.com, linux-s390@vger.kernel.org, 
	luis.augenstein@tngtech.com, maximilian.huber@tngtech.com, 
	gregkh@linuxfoundation.org, arnd@arndb.de, linux-arch@vger.kernel.org, 
	shuah@kernel.org, linux-kselftest@vger.kernel.org, acme@kernel.org, 
	namhyung@kernel.org, linux-perf-users@vger.kernel.org, wnliu@google.com, 
	dylanbhatch@google.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 1:22=E2=80=AFAM Mark Rutland <mark.rutland@arm.com>=
 wrote:
>
> On Wed, Dec 16, 2026 at 09:59:52PM -0800, Ian Rogers wrote:
> > On Wed, Dec 16, 2026 at 9:52=E2=80=AFPM Borislav Petkov <bp@alien8.de> =
wrote:
> > >
> > > On Wed, Dec 16, 2026 at 09:46:15PM -0800, Ian Rogers wrote:
> > > > Overview
> > > > =3D=3D=3D=3D=3D=3D=3D=3D
> > >
> > > C Dec 14 Ian Rogers [RFC PATCH v4 00/15] unwind_user: Minimal DWARF C=
FI user-space unwinding
> > > C Dec 15 Ian Rogers [RFC PATCH v5 00/16] unwind_user: Minimal DWARF C=
FI user-space unwinding
> > > C Dec 16 Ian Rogers [RFC PATCH v6 00/15] unwind_user: Minimal DWARF C=
FI user-space unwinding
> > >
> > > Stop spamming!
> > >
> > > You're sending a new version every day!
> >
> > This follows up on today's SFrame meeting and was requested by those
> > attending. I'm happy to drop you from future emails.
>
> Ian, that wasn't a universal sentiment from the people present in that
> meeting.
>
> Steven had said that since you planned to delete stuff, it was worth
> sending a new version with that deleted before he would review. That
> didn't need to be *today*.
>
> I requested that you wait until January, given that people needed time
> to ingest the series, and it would trivially take days to go over one
> version of the series.
>
> Going forwards, please wait. This is on my queue to look at in January.

Hi Mark,

When you expressed this in the meeting there was general disagreement
with what you said and people said they'd prefer I didn't wait. Given
the limitations for your/linux-arm involvement on this series, I'm
happy to drop those parts of the series going forward, making ARM
support a follow-up item. Let me know.

Thanks,
Ian

> Mark.
>
> >
> > > From: Documentation/process/submitting-patches.rst
> >
> > You are quoting guidance on resubmitting the same series or pinging
> > reviewers about the same series. This isn't the same series as made
> > clear in the cover letter. Indeed, your quote above shows a differing
> > number of patches. Anyway, don't let the content of a series of
> > changes get in the way of wanting to shout at somebody on LKML. You
> > may want to watch the youtube talks from LPC on AI code review where
> > the expectation of slower feedback was called out as being
> > unreasonable.
> >
> > Thanks,
> > Ian
> >
> > > Don't get discouraged - or impatient
> > > ------------------------------------
> > >
> > > After you have submitted your change, be patient and wait.  Reviewers=
 are
> > > busy people and may not get to your patch right away.
> > >
> > > Once upon a time, patches used to disappear into the void without com=
ment,
> > > but the development process works more smoothly than that now.  You s=
hould
> > > receive comments within a week or so; if that does not happen, make s=
ure
> > > that you have sent your patches to the right place.  Wait for a minim=
um of
> > >                                                      ^^^^^^^^^^^^^^^^=
^^^^^
> > >
> > > one week before resubmitting or pinging reviewers - possibly longer d=
uring
> > > ^^^^^^^^
> > >
> > > busy times like merge windows.
> > >
> > > --
> > > Regards/Gruss,
> > >     Boris.
> > >
> > > https://people.kernel.org/tglx/notes-about-netiquette
