Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797966104;
	b=oqJZ0w0IKEHqfT8JnE0ErHeUMPOz9T3wpXAN5nn8+Vvbq3eMgku5nwClXJYcrlfAHGDF
	 j0tFLKbNYEarHYozD9QeezjGuaNP0Un8GhhFTOk5syB+vL50tmY0m6f+jB1/0e2cwpdt1
	 Lq13hiycd06wJghrp4PudlfVQI+WEYd20XnY9i2lUXgULdelGbhrCN5RVV5AC1Pf8WROu
	 05EsIGkgOitrPDXw0IJ4BgyY03oXUPX7KGOmM9sp1v4ZatXzaXY4H3SqxQ9ixI6xyG6wt
	 qjxLyzDDR+pQhutw1SiU/OHikWytFFqLfb+aw4OV2MS7ZQeC3oy8dltYC0pD+CfhqKA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797966104;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Gxine4qGHh8lAzQcZOvFF5N0BoOuqGp5A5ndP5PFi7c=;
	b=Jbbv4dePnceb22dCydsBUYXy+45NOEGW129krCqBIAXmNI3U0VhRd9ArwrKPkOeV6Khe
	 AzIU5cEV8PMKuuAlsO67WPTsMAlWgti3tUhgNfvewUIlX8WazKgfDnyd7Y5WpRjIrm6CO
	 WU20GrjIb9COZ75Zn6YUvfe+I/BtuSqo8n4OxWh8P/+duF56wcIPrjct9XXdAm3PSbaNt
	 cRmO08XdRtDq+jOnMpxSfDkq/SU04WDqJvXPYVGzF/6eHKl8a5ETL8hU5pHbZ7E07tbhY
	 Md9GUwFp+BfGrmGZlE81urquKsWVKIdZiyMJIS1nxXkNoDKeLPbjSNFQ0IxZKEQEvuQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Quv7dX+G;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54367606A31A
	for <linux-perf-users@vger.kernel.org>; Tue, 22 Dec 2026 19:01:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54367606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Quv7dX+G
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so9643145e9.0
        for <linux-perf-users@vger.kernel.org>; Tue, 22 Dec 2026 11:01:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797966103; cv=none;
        d=google.com; s=arc-20260327;
        b=M5dST9XM1tH1s0V9KCxOVQVZARVcBcOSnv5ydo1Df89zEPrMcWLbxjMd0Ty5pedt8V
         mXg9hK9GNVKeoOkENZJelxBeSTskBhmuv+Lhg7cRFCYWZMBERnFrBm7bF0wkXo5rk8mp
         0agH0ASIllDaXsXRlFuzryMTVdIk+V2+bxVV89uNwzhbO1mR9NvnqLEZS3JeCSCLTQGq
         pijEBry32jFWEsnNkU7UD/wsWpABwYr58f9M+3I4xNXsCXXguBygyatZbt36osju9fqC
         woK2/zCmTbGgEbW2EFLasSojA438M27Yjy3z5Cfo7IljYNY4jBHUjfk4y+Mg23W8Zef3
         LOlg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Gxine4qGHh8lAzQcZOvFF5N0BoOuqGp5A5ndP5PFi7c=;
        fh=rgl9hrnWZu8r51j5DcGJ3GcxKVKFoFoV4xhgebEai2M=;
        b=DFySntV5kMk61HDx7IJtX7363x91QYvUOLwPjIuuBdSkGt2bOb11I63avH1ZXl4F15
         IiwB/sBulOdF00jvlswb0V/mraBX/3zTP8lX+AXi7I31c+GGu8RW13akSaI56xIzoaMf
         WcJEri2aCNsWeEEFARYY6Gt9hnrwtxBoQo5Jvp3Rs1rhTeyF+NWYTv+m9yA2ZJAbsjES
         bQPfdIVXzuJVCYQW2G9mss33Q3MyB7nn61x5BAeaY51wYGsSS5zfUw/WsPr/5njec93L
         tU2we36Lo94Wig5QVONfkj/NfYArnwUlkQ3TzTkck2UMPF738fa80Ejcr4gCKOpA0piB
         pE/A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797966103; x=1798570903; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Gxine4qGHh8lAzQcZOvFF5N0BoOuqGp5A5ndP5PFi7c=;
        b=Quv7dX+GWmjObGFvGA3MwTcxPCBeMXN8j9rAna2LFZih4tEMD2ilYt/T96gjMVUFj+
         kaKZm5I8jrWn/U8em6buevWVNzxzCVDNZfV7UWyBIIk2KSJ/KKQqN5gOnab3iOtZvTk3
         DC55GTd9/G7E34hRMKEX9hU0oex9Sx5V/gR0VxwfTY95FEBhKQxZZcn6m+Qc6toWxaqE
         l3ihE1WPv3pJUI5sp8XN5fih+C+PKhByF1GEqyQ/ixI9txEYdr2fI+sWM81wfM7Q4+MH
         FfcRFaiLn4O0KzPkBg4NWFz2eD8JzMODlvr8Zd09wDu9nLaitSGyMUlVnM4HjgiUEuPJ
         lbKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797966103; x=1798570903;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Gxine4qGHh8lAzQcZOvFF5N0BoOuqGp5A5ndP5PFi7c=;
        b=VxP1I+6OePNLsUo2EMkdhNt4unVKwHmdFGRC8m5Dh14bTFFt8mb7cZ1QkJ9DSk0//N
         nI8C1CABQL450j2vqE28gecKwoiG6c/YdY1SMZNGAi/b3hLIzZ92cQQgy16FM1FcLqBu
         GW2m1cemjk+6Rlmh8LgnY3Z4LFhtMRwuiUkuoEAwETk4Wkbsgdn1fnyDK41sqhV9JRxo
         IYr+u8/Z2YLgWLjp1VhXVZmemIfEQedGN1yVqkPl6sXVLbIveMYbDyXzmmPl68bzEP0G
         /2h60+1sODNiZMWfoWun5gvBmRjsGjEey+3oe9ef/wcDG9ESgDdieSXWHmu5sTAiZWp3
         95ew==
X-Forwarded-Encrypted: i=1; AL+hErGk2ROmtGmvHShn0OP2SJGxRauT9knfSmhlOkRkZ+n5iU2pD9RRp718fx+8JYWEbP44l8Yy38094gaFKNmjOUf1@vger.kernel.org
X-Gm-Message-State: AB4q+uFT3mMIfsBiUa4qgIrgI1DSCwWwk7vw8UKhqMvZ6jBe3cEwD6cv
	UvGn+SrHCiShHH48nx4kX6CK6oUI5A4Mu6MCq3RNxtTgvx3W1bS4L+i2R9J916iZR2unadID+hC
	A1TcXW33dFSe2RU7DA7QRhq+uthUdTK8=
X-Gm-Gg: AZFdTZcRNjrlRTYzYI2m68wCudpTDyWBHhHYYiALrNToF01LXhTlkGuPmAgcc7tva1d
	mCPwRbei5ufG/OJDpIFB9Q0IWEse+m+lzADVRgykEcqQ2gjyCPqnaqMBTbu+nNMzOpY3nWR49lf
	bay4Pr0lf94Upwlj/kCNbvCq7LiIexKNFVQKw/Os3u+FiwZPsxrBzj4H6+FiW9jwgkcIicEqsZO
	c3Vjd/dKH44S8eKgLRoVBhoL/ct4R6t1nbVcb+v/ZehlAH7veF9IBl12kKPSG4+FJLc2vGVkI6q
	o2rLcl9VRrJzrvR+Z2bG/Ym1CNlORNw505Mwjp4AyK84g2m95NBjQfP9Rfaiys5awqLMkNPwdQE
	tOkO7g9pA2RVmoSQI/K59TCUw3imoELWhEaCI2cuh5+hvIU3MwWWUolhkA36MqKSf1i5/bJ6Jkd
	bCMFFk85qhtkDKOcmX96DOz5VbQt+x1jbj1iZkLko=
X-Received: by 2002:a05:600c:800e:b0:4bc:3ac9:31f1 with SMTP id
 5b1f17b1804b1-4bdcf8ecfb2mr51058375e9.33.1797966102372; Tue, 22 Dec 2026
 11:01:42 -0800 (PST)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214202049.2647021-1-andrii@kernel.org> <20261214202049.2647021-2-andrii@kernel.org>
 <ayOyoVZ84G3a5rp-@J2N7QTR9R3.cambridge.arm.com> <20261218171414.GN7232@e132581.arm.com>
In-Reply-To: <20261218171414.GN7232@e132581.arm.com>
From: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Date: Tue, 22 Dec 2026 11:01:30 -0800
X-Gm-Features: Aa3M54pMBYsJKNi5-e6NFqkcV6nZpsC8C7RPdB0zymvUqBbDFsatvRHty7hgqCc
Message-ID: <CAEf4BzZmk5q+ww=sya8rH9mXPfm7YQRMYZKQgso_7BmYy8q-4w@mail.gmail.com>
Subject: Re: [PATCH bpf-next v4 1/3] arm64: perf: Don't report the caller
 twice in caller-regs callchains
To: Leo Yan <leo.yan@arm.com>
Cc: Mark Rutland <mark.rutland@arm.com>, Andrii Nakryiko <andrii@kernel.org>, bpf@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, catalin.marinas@arm.com, 
	will@kernel.org, linux-perf-users@vger.kernel.org, peterz@infradead.org, 
	jolsa@kernel.org, rostedt@goodmis.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 9:14=E2=80=AFAM Leo Yan <leo.yan@arm.com> wrote:
>
> On Thu, Dec 17, 2026 at 10:00:01AM +0000, Mark Rutland wrote:
>
> [...]
>
> > > +static bool kernel_callchain_trace(void *data, unsigned long pc)
> > > +{
> > > +   struct kernel_callchain *kc =3D data;
> > > +
> > > +   if (kc->nr++ =3D=3D 1 && pc =3D=3D kc->leaf)
> > > +           return true;
> > > +   return callchain_trace(kc->entry, pc);
> > > +}
> >
> > NAK. This is bodging over a bodge.
> >
> > Either we can make perf_arch_fetch_caller_regs() use __builtin_frame_ad=
dress(1)
> > for now, or we need to fix this properly and stop creating a synthetic =
pt_regs.
>
> Just a small observation. In v1, __builtin_frame_address(1) was
> proposed, but Will was concerned about the compiler perform the first
> unwind step [1].
>
> In commit c607ab4f916d ("arm64: stacktrace: don't trace
> arch_stack_walk()"), I saw Mark noted that GCC developers had confirmed
> that __builtin_frame_address(1) is safe on arm64.
>
> Perhaps it would be worth revisiting the v1?

yeah, that's what I'm going to do, I'll send v6 as v1 +
__always_inline just to be on the safe side. Hopefully both Mark and
Will will be ok with that version.

>
> Thanks,
> Leo
>
> [1] https://lore.kernel.org/bpf/avxJjTWOp250aDYC@willie-the-truck/
>
