Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797530758;
	b=rAWSyXJhBRw7sMv1xFcpRVDYMr5KuN5AkM3awQz5sGYazW9dj5plWztK2HoTs/pz3xeg
	 0AwPpenGfV/hUDT/fp49FfO5CrFw50TtEO+Dlk4iIkm9BfEgPxpSEv+GZKROxjW08lxjQ
	 BAGp7OMzXjIHTfmKqoytKdP4+tzfa2YGyug/ShURRg5aZdaF/KZkYkj0xnW31ljG1ERFH
	 Sn4esInqas2I8drPN5nekSNCwmcOENvRxoRrrbqO+zWQQ2L+/BgSaCusrQu2dCYGJYgTS
	 /itGiszz+kuh/8Fbx9zrJDm/UrriTMSUqi1raIh1IltzbQZwNa+ziUSqo1e98eJXIJg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530758;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=c7zm67f3jUz24/roys+4WpcD9JHD1m2XEz8oLRMbaTk=;
	b=bW0VGNjy9fITjM0xtFVLvWy7gaL7xs0iGbhW6D5hxtzFDsrxz1wwAQbZlCGbmGkmalug
	 p9f912CgCTH8zxFLa8YGLRoumAd9Fbt4hIYyqGwpvjQQhdTHnT/lCbBsGeNlseiO+XIs5
	 uVAIXh48tqFEk+G/W1EZmIsT4SIK0UQwgYjDDbwVfm/mLhDX1f2C3YOnZZ0eZjVTF29s5
	 J4suhtzmtno5SD/7dARhRz9VfSO+Sr9F0oL2LKiGh2ZaHSU9vPe/w1kYB4AF1VGQEUP28
	 KaTKRnPYTdpkhHQHRS3x7GVIes5qdPrveqv1nsNe70hdKsPeaijx4QteyQjxx+tZyJQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KXzXT6GW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1301606A332
	for <linux-perf-users@vger.kernel.org>; Thu, 17 Dec 2026 18:05:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1301606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KXzXT6GW
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-560369c1dbbso3121cf.1
        for <linux-perf-users@vger.kernel.org>; Thu, 17 Dec 2026 10:05:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797530757; cv=none;
        d=google.com; s=arc-20260327;
        b=kLDtWvwsMH+aCk5Py39NmaW3qOYVBBc1c5a+ma2cugSdhSkQg8XX8Val7SdPCUIvBl
         3xYtnTX2jcWG2Xt6OQTCyA1vSWH0uQhC64ExkdujEZ7uk7gGii1lX7feTqw0+K7C0H0l
         N/wWSQgkFPRw3iIzpGFcrA6bVtMN5ryiLhsrZY8kiOqQcIxsRwg3mnfPR8aotZAcdkoO
         XU+ohNK093KcAzsnZjFYf87chDy0qEuMWKOtXRlN02b5j3ipmGH1rm68Imq3uYA6rGxY
         Td3GbQ3/azrD4QrSHz093vhXDNACl1dv9TY6uLkXci3fEL9Lo+LyagcuVPJlfJWjC2IN
         1Y9g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=c7zm67f3jUz24/roys+4WpcD9JHD1m2XEz8oLRMbaTk=;
        fh=KRibhqY4ZpADM3cvrC29Ef9fvojpjpYKaF/xpOkjBi4=;
        b=eGGUcfglXW8aZmxBrw18NHKnw+xrruQc3SkHwPyYBgj//OlpXPYpoQNvssMaYM85/T
         +6H302KIVgGPv5x+9xFcp3jTHHwnETodW5H1lMCyPhn++64hSiAjeQIdpRhzKVprt4oI
         ranaZCokBlhL5IU6PAgOqL/Kjhu0Ig/F/NdIFzaeG09sgPvWvpMBBdmQjKAxPKCazm+D
         c2lpcKRKEO1TPZfNN5ygTN1tenKWuZaxMIKdQPO6kZwrT1d5c7pGIy+kVM/a5NQ04HTV
         VVXn5i5G0UX/8Xtqb1YDgpuwTE+hMOP+xmIrNkaChiLMvBIMZOkTTH1wlSZ3d5x/Cl9A
         vvmQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797530757; x=1798135557; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=c7zm67f3jUz24/roys+4WpcD9JHD1m2XEz8oLRMbaTk=;
        b=KXzXT6GWTZzpOEuJ2rtd0v1JH7NovUCB5RAC5CYFvXtRkZAnXWSUZUtegyaC48YuRk
         EIpzNW+9umsXzftYSs9QysIxybeGCv83O2X8ljPLXZQL00bFsmXHiZoBkAXmjzGZaKqh
         7Qw7Etytkyppi5h3vDds8vWfpGz93KtFniPQ/tk9ejLIch5ohuGpD7+rxCz4P6s5yJ24
         15lBIAs7JUTKWpffe7+otCto9udakpZswTPNQuc+HU7XlSyc6xhZ72GI6l2o+yiVarsb
         vP8jwHUNL10cg3aZKp+wknY+fywZdtD8M4JKXg1yV0W8f2HwFKdAZ5a75Wlv5MPoidSV
         Hwyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797530757; x=1798135557;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c7zm67f3jUz24/roys+4WpcD9JHD1m2XEz8oLRMbaTk=;
        b=JBdGjw7xl5tMsygIaTm1xjtkRojvmTKXkNbrAzn8ctWN0uRjvEV3h5qiRDA9HqYPc+
         IxrEKVjOubYULvkXtkoWIIXvw5QC9OC48F7RxvPQKscixvMUH/bXVRhU6aQFVKXMdB6a
         9LIXJ/yxd8ZQ1iMo8HT8+c5BjsnBYk3LOKoE2fbYiLCualE2n0b6v1Y0O6CvZ08/z+Cj
         lditi0GQNTO8GEwvxbijVW16McCySvvxCi0EmJXSZ390ds/o0z54r0Lgg/REYoka7IBD
         x6VCsTCVnUpMm0sunU6fNv0oIpjppbVC1xJnzCESJfb6BR8C/RB5iVgno/xdN7jocvbr
         IMCQ==
X-Forwarded-Encrypted: i=1; AL+hErFxPFAhLXbRIkYfrm6jGt2LDFAbt8zanTstrNf+obhMZodUjHRTYhRR4dTpof6w3s9grnbcaj0/i8fRkM+zVDlQ@vger.kernel.org
X-Gm-Message-State: AB4q+uEkymhGMmW4kKhOBCOlaR3SISx59gYuF1gLPHhikyQJWdCkqIn5
	Kcaj3Iv7TNmxO2KTiAUJXvf0WS1r8VeWzKH3KjWjy+IsHl1bKfPucM1qHYu29tqrk/uwkMaTh8b
	sut1kMzJxiSqBhqwKxL2ra36xi/QHV0RK21kFRnDb
X-Gm-Gg: AZFdTZelqoP81SVAq8pBhh98hQbNg65gWFXymgL0xL+jkJ9U/SBTxA9DrMrs+WWbYYF
	r5TDDkJ8ffwZ4rSCk8gB+OiOkfF+vq/sv2o9usFIoH+mwaeuUYP4vHWSEf9n8x0ulbKkNg+y8qT
	OXvdii3GTjehqQbvfpuF++P0p5d1BUwzc5r/zRyJ0+OoYITa59xnrAeGcrUx8GcQJHq9d9HJxa8
	hoKlvTydUDqxjZp3fOfrPwwFE5Ql5LXQVvIudlLG2KVyPTCZOd6fVbQrNdVIIXfDMkfCWDrhxDO
	H0pl+MGRs0H7Y4lAJYcZqWJPwCnHif0vpQh5NLiLIuPSIx1VUHgNfff0sisUZQanKLqndBfyGgv
	gSbawLhjs/BXb/FlprL7WhloA242xlf0wyWlnVtFZtscDa3cb352FNm8zsCKkrUPaiovfSMoR8K
	X3bXM7+GOuIycw
X-Received: by 2002:a05:622b:3cb:10b0:531:282:6560 with SMTP id
 d75a77b69052e-5605aa5c4f6mr1627751cf.15.1797530756333; Thu, 17 Dec 2026
 10:05:56 -0800 (PST)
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
 <CAP-5=fUxp5agPgMuumbrLWMpNMTJ=0ZTpnMgUjajGhr_rXQiBg@mail.gmail.com>
 <ayOpryzAxxqZVnWa@J2N7QTR9R3.cambridge.arm.com> <20261217085607.24ae69f8@gandalf.local.home>
 <20261217105937.13df4392@gandalf.local.home>
In-Reply-To: <20261217105937.13df4392@gandalf.local.home>
From: Ian Rogers <irogers@google.com>
Date: Thu, 17 Dec 2026 10:05:44 -0800
X-Gm-Features: Aa3M54oF9UaPOV2K_ILjc_RhiGFdV9-zZLFpET_u2QDRhJ883n39BTmCWUeo7Ew
Message-ID: <CAP-5=fUD1XVa8s2i5pBSm+n1cjV5cLormcvBYUnUxvazK6PxFw@mail.gmail.com>
Subject: Re: [RFC PATCH v6 00/15] unwind_user: Minimal DWARF CFI user-space unwinding
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Mark Rutland <mark.rutland@arm.com>, Borislav Petkov <bp@alien8.de>, linux-kernel@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, jremus@linux.ibm.com, jpoimboe@kernel.org, 
	peterz@infradead.org, mingo@redhat.com, tglx@kernel.org, 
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

On Thu, Dec 17, 2026 at 7:59=E2=80=AFAM Steven Rostedt <rostedt@goodmis.org=
> wrote:
>
> On Thu, 17 Dec 2026 08:56:07 -0500
> Steven Rostedt <rostedt@goodmis.org> wrote:
>
> > Ian,
> >
> > If you do have changes before Christmas, I'd like you to send another
> > revision. But perhaps trim the Cc list.
>
> If you want, just send them to LKML and linux-trace-kernel@vger.kernel.or=
g
> and leave off everyone else to not bother them. That way they will still =
get
> reviewed by sashiko and I'll have easy access to them via patchwork.
>
> I'm surprised that the x86 mailing list doesn't have a patchwork componen=
t.
> Well, I'm not really surprised, as I know the x86 maintainers hate web
> interfaces ;-)
>
> But what is really nice about patchwork, is that it only displays the las=
t
> version, so if someone does send 10 versions in one day, only the last on=
e
> is displayed. Hence, I'm more immune to the multi-sends than others are. =
:-)

Ack. I will drop everything other than linux-trace-kernel@ and
linux-perf-users@. Often times it is hard to know which exact list
someone is subscribed to when they complain about volume. I'm not
trying to flood anyone's inbox and care more about the content of the
patches than their delivery mechanism.

Thanks,
Ian

> -- Steve
