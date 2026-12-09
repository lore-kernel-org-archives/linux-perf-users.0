Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796851654;
	b=vQO2ZmgPvN3gL6itfo51GBliRvxAQgMXHPrgBZgWFh9Dm9Fu3FkGLLJeo06GxXVJ+Dxw
	 QwAh94Kyw3+YnXiMScfSIdwquszPeA1oCFahDfCF0nxfU5pi9d4r7Rhu/nbxwyIsy/C6/
	 ErLq/RzPzzlupiNMcV/cx/rCxRgrZ+yv2B+jcY+/m93guPAMqY8JeBSJummfHdPccDED7
	 JTDSDBQcpmhJDcAD0+vYFvE8XoEvHotOwCtKSaIXQxkVDlSgtd5TyjISNFZ4yVuXHhFd0
	 TbipG359EuH0+jtvY+zkm8W2U7gMEMuYKM18EqL5TtEYSl2ljTIC9JfutEbnQRMurSg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796851654;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=8GKgI5geKtXQGpVUkIK5q/SwRc/UpkXdQc5UreKRbU0=;
	b=qLvMtbxTuAU3+DpYZ5eJMxB5yXHgpEgBw1J+6Jtx6WGs/a7HSkCkONG66jpdou15DwR3
	 zmeVJZHdRBm/nszU3I39Q7rcl2zOfpHkYG4Xn2Wcx1JvYKlZ6uAUsSTpaLFnEVnXBsh60
	 5lxE40rNiQN8Wnh6aeJVN68BqloXbRI+C/PAmf2vCHTAsgbqiRT8/msX08fKYU6PS71S5
	 DvuD5o8fxkl9pbPAKq1F+LTAThe2m1FBkftkoMBvtDolrNLxlkDYfXgsEie0NQj1zQKRn
	 NUVsSv1UjZUmCyd6KqEJ6riK9N+CvUQMSIP1Ne3oO6e87PdctkVoU20zyrDbo50w5vQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=awo68d23;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B53CF606A32F
	for <linux-perf-users@vger.kernel.org>; Wed,  9 Dec 2026 21:27:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B53CF606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=awo68d23
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c516a574bffso220634666b.3
        for <linux-perf-users@vger.kernel.org>; Wed, 09 Dec 2026 13:27:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796851652; cv=none;
        d=google.com; s=arc-20260327;
        b=bcagCFVf1E28sOhsV8YTejr+IWyLUDrkbCysq6mDwR9aRDQgc2yJylV86Nu7pBa80a
         XCiMZJDbPcf6aG9uSjMolIHoH5ABEv+daIoAYOe9lyPeBFOA7nsfK7O77yNHSv2eEvdV
         j0ORbdv4gtO2pFRXq+oqVlKEbJrKD71NzaVZiynfzKNW15Np/+HFNHh6Ss8+Bq24yESa
         D0onEZ1H8USCXv7HqdtkHw9Fc337iMRzVxcieEYDcU7YKw9qSto81TOaF4R0qmYNZKnW
         u58pSpIE8y0SDL5S4/XjpS9PH05/Pitnm3NTQCkgGbAdzqkpTYZGrrnz9crXRGeOHN51
         AOaQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=8GKgI5geKtXQGpVUkIK5q/SwRc/UpkXdQc5UreKRbU0=;
        fh=AnHsk0R3EJiJMS7HfpLO2CArrk7DXpkQIqg601ggNxY=;
        b=U5n9hMKvH1bQhz9HrNnBN30LEqx2pHq6ij/3KgcC6AfBJMGmy0+2F0FNKGlAmGEJsh
         Oz70aOQw7lU5XEcjBhQoan7K2nnsR+HhgtPOu84Hn1E/5GCyjlsVdlNrGV0ksnFgZGri
         jkPiCgXJJw5uomFwN0a9ImBOGuOZ0klvGijoOBC2LOER/o+fmlotVNpZTCUGyyG4EAxm
         OytKZItCsYYV9RLhLFFUx/fJWWqTs+oUOVUQ41T8jA0SUxEPjmbeQs+jMuOCSVZkRYat
         GPLaH0WPkFTQdMX6IWzeoppGFIoW+xTwOcxofw3oOcojYIPXRpkovz7gPwyyUNUhODHo
         tXZw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796851652; x=1797456452; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8GKgI5geKtXQGpVUkIK5q/SwRc/UpkXdQc5UreKRbU0=;
        b=awo68d23DioApyIzeQQKANPAroLQbXfinc0z9Ws5mpQw6aZCYHcaurRu/x37LNRdIz
         0/+ydaRR0amLzgs3c0fe8AT3sp10+1nXTqotbh3Z1GBmVJpcqHCnQkkRHN1uxNflbkUy
         HJGejxYH6C5PB/KuNcRygFXLGCxWF7U2LopQM8VirGOua4yW3H0YPdRsDc9kX920pe7T
         +/VyjCT0JBFJlc0Lh26MS89kYaeljlCJZP0nRERtfb3ddd/gdgETrDRfVLFPyyYOpxdv
         lmaYWYyhLN7Lsr6pEQyKWG8zhvQxY7qFw40hdZJItXYZ+YEX3rtNjo1cqHjjkbUJW85t
         VD2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796851652; x=1797456452;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8GKgI5geKtXQGpVUkIK5q/SwRc/UpkXdQc5UreKRbU0=;
        b=wMu2YNGHbILldwlxSBbDBItxBoe6cZHbhPOpYyqoyw11Q1pha8V6bFGq/C9XXrbVa9
         3pauhvspA2KkV7358hajyv3i+mHYTeu4UtIL0wb/YdyxYHZFS+uSZtvyYPsiwrQwFI2X
         L0z1EnTftMZv4hzLLbhFDK7ImChdB5jp586iB+Osfv1MpCRynoVelVzWW+W7KliIwVlk
         OSvDVJi5rO9n6mq7rXD0s00bJWq1SIYumwlHslzm6ALw8R4nRTfQ5cPPfzelJBtu453l
         UCIvKA684m576j0m6va8cv4xIDK6HHxZLLD54mTBuNybyGViqUa2Oxa4vWJOXuD8O1+4
         romw==
X-Forwarded-Encrypted: i=1; AL+hErFMc3/OoMYVgHJtsuBrV9Hwbm1BntCvqzklWzX/qQCtZ+H9N7JxiWdX8n9M1cxEacN1iEgEPiG+MQ1jO9nSs//1@vger.kernel.org
X-Gm-Message-State: APuU4Z9fCKPkQiHV9zeZ2HpZuYwiRXl6AL8EegpK+7iSuo6YQqnqLAOM
	iBgJ/HMHBqnBAcHGUdR9tNS25XOAIuQcbP5ZM9a4bhn08+hQLOX96I9MjjaaCrfYjxBYDGPhwoc
	y7D3xd3PMzmYBHuO8damDe94AWeEaEbpRtlVsSi1s
X-Gm-Gg: AZFdTZdt9bF0q/d+c+NcPaHJHdIZnS7Z8blD2iqc81TzQQAzSfnPH4fSxTn4zxkXTxg
	A4f52PJP0+BS9r9vElKaiQpaTSzP8OiJCcZBuXxHQBi9tjRGaEmbl5mNWnwhO4aCnQuYXbyhSsm
	bOf/JJTyfb736AqZ0r+0cqMLkSu8M+JUle/KsiKEhwDKk47igl/yrBy24xv9QUm6y224aD3Lcts
	NURXvR+EWnFnMRYF/l9RJoeUIHt5j24ErN3Pg1uoF2uEWCnAQA+pmejonmLoMqZT7kgyHzOpjeU
	tg74s3p0dxCnsDJp390AtJdug+Q6BA9oQM48IXf9OWA2521h3EliIou5jU3JfRhe9YCcvuooYEW
	z96Djqvx4Ckm9lHbF6hYO2Az0wK0c8Bp3jIsAW9U8SJutEe0HdBt/vu8tNWLoWONjAWE/xpVvOi
	HWGxA5CKYei8+qdbgWfLuFzS75jITVx527sqVjs0O3SqFa07Jav9izKuhoqczFOzHpUzEJu9oDv
	idY8+1ROSWacWE56Clp+Y4spNZiUN6bJsO7k8D5iHTRdrEjm7Mc
X-Received: by 2002:a17:906:ee8a:b0:c50:95a4:d2d9 with SMTP id
 a640c23a62f3a-c5596706b9bmr321341666b.49.1796851651546; Wed, 09 Dec 2026
 13:27:31 -0800 (PST)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209163830.476066-4-jthoughton@google.com>
 <bebae30ad1c86873b94ff81f011ae4da1a01773077e26f3f6c1389be73d16dac@mail.kernel.org>
 <CADrL8HXptMk8uP4CBD2fjOuMXxNxQBx0+9vQ_WuUC1X=UkaAuw@mail.gmail.com> <DNGI0HTHQOYH.126408EK6MJP9@gmail.com>
In-Reply-To: <DNGI0HTHQOYH.126408EK6MJP9@gmail.com>
From: James Houghton <jthoughton@google.com>
Date: Wed, 9 Dec 2026 16:26:54 -0500
X-Gm-Features: Aa3M54qiLkTTC_9kb1WwB_oOUDxHOLXcV6ADhg42TOZY_4Qzc67bGggvyeKPowo
Message-ID: <CADrL8HXs11TPmjPMoACAgwJ4x=3fFQF6fxJ7ZZJH5+Hke2jLXg@mail.gmail.com>
Subject: Re: [PATCH v3 3/9] bpf: Fail sleepable user copy helpers when
 current->mm is NULL
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: bot+bpf-ci@kernel.org, akpm@linux-foundation.org, viro@zeniv.linux.org.uk, 
	arnd@arndb.de, seanjc@google.com, pbonzini@redhat.com, jmattson@google.com, 
	axboe@kernel.dk, chleroy@kernel.org, david.laight.linux@gmail.com, 
	david@kernel.org, chris@zankel.net, jcmvbkbc@gmail.com, dinguyen@kernel.org, 
	schuster.simon@siemens-energy.com, dsterba@suse.com, daniel@iogearbox.net, 
	andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, kpsingh@kernel.org, 
	matt@bobrowski.net, peterz@infradead.org, mingo@redhat.com, acme@kernel.org, 
	namhyung@kernel.org, rostedt@goodmis.org, mhiramat@kernel.org, 
	linux-mm@kvack.org, linux-fsdevel@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, kvm@vger.kernel.org, io-uring@vger.kernel.org, 
	stable@vger.kernel.org, martin.lau@kernel.org, yonghong.song@linux.dev, 
	mason@kernel.org, ihor.solodrai@linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 3:52=E2=80=AFPM Alexei Starovoitov
<alexei.starovoitov@gmail.com> wrote:
>
> On Wed, Dec 09, 2026 at 11:02 AM James Houghton <jthoughton@google.com> w=
rote:
> > Thanks, yeah this is a good catch. I'm not sure if changing the return
> > value in this edge case is a genuine problem, but I'll add `size =3D=3D=
 0`
> > checks (two of them) in v4 anyway, unless someone tells me not to.
>
> Pls stop acting over every bot comment :(
> -EFAULT is fine.

Okay, I'll keep it as it was, thanks Alexei. I figured this Sashiko
feedback was pretty unimportant, heh... I'll try not to be overly
accepting of its suggestions.
