Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796704207;
	b=MnBZccMlv1rrk93lncCyhiwhWmTUrfDINumdGPCXOkQJP2/IkPlJ77MucZQnWziZtgwn
	 dg5MbYKedz9sMXfsadDCmVtYd3L22w9+JZrAytRk1pehAgw0TY4OeAg9lLbcWOXhw7P76
	 u5k6cuxRyco7YNMS2uIMGleRFjKI8oKL/9BfaOpy0IhHhVo8qkytO3U5jvW5kpOuXNdz0
	 iyv5o4pSOhiVAjoKXvo8q+2rUSyFFmqVI7v4QZd7v+bxvfu4UgxEnmDiQSvg4V+rwr7ad
	 +iR2d2P4t7c6KFDHOk8sF7iIGzuRarrfKI06Ikfuno2sxg7+KrJ87rDRq3yGROTV5wQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796704207;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Subject:From:To:Cc:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=w1B2adrUzYuu8v16hzID7w65a8y+qrSIXy4fIL7DN8I=;
	b=YbrcKD3eWW62n3sjj57MiyE2QQ7Dbx1eu7LjQM4TgNXw+95Ij52Kl1DXolb6rh+ZBA/E
	 M6SdnKvqiz9bpQZCEQfkYWmVaS4oCO0wpT58W3UUWdj/LRBPhWqURM4sYGYWkjZTnz+VO
	 pAJoAYFTqND9k/wAqXfWtntdu0YEG6X9PU833rnac6U4HI6gdxb5dPWwDXOHxGcIGxima
	 wW3CSjNRjkKuGXJPt+3KYaupaeESMb1ufT9x06TucS+qbVV4JhILuMQ/AP9qWgof39H2W
	 pmGcdQhG2sLy1jboL9W3WcHA+ryd+x3E5dK0qJDR3NzcPsf5YMu6HqqBgE2rG+C/CVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zHDEfsSS;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF64B606A33E
	for <linux-perf-users@vger.kernel.org>; Tue,  8 Dec 2026 04:30:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF64B606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zHDEfsSS
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8c4cc85a315so2613567b3a.0
        for <linux-perf-users@vger.kernel.org>; Mon, 07 Dec 2026 20:30:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796704206; x=1797309006; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w1B2adrUzYuu8v16hzID7w65a8y+qrSIXy4fIL7DN8I=;
        b=zHDEfsSSV99W4CYpjCe9mR9CglzPMSo9UbwbuMXvB4xqN1jqekL3rKKK5u4zOfPOkE
         mgwg90rLs+7IOpeqKUa27ACyWFY4aMCRx/xfI+wUb4hU8scCFsaUEzlU6Q9p2ooja/q+
         lRtCjnNqtdW7j0NtOZy5V2biByjlcCnaaoAfbLB9Wvr36/nnzsF6ln9hVpfouLyCRf+n
         AIQRnPCp+weEPSTTQ5p5VEfpF+f0yPmotDEwiSDIPvrPYH3n/mIJ3sfuTyWGD9INna4e
         lJrPmAv3QTu8RMxLvJykyXaqD/DwgXweb9TMK7aZLLW8QD/xTfJ4th++9+Ol2VmQkP66
         UZpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796704206; x=1797309006;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w1B2adrUzYuu8v16hzID7w65a8y+qrSIXy4fIL7DN8I=;
        b=uH7vBSKpeS+rRYX8VSMLTXc4tl4QXmCs8W20PNyFE7JaivWcf+bHcVaH2O5Whah6vy
         X+J//n3cIz4eMnibVwuEjLvl5MZLB5/P5WZuEWKRS9DzBGoxvvkd/EfX7c/toCnWUYTC
         UaElLDW5YcHmCxiG0MbLwpQE6wwQdnkkJazgfMxqIz60QT1weG10BtGRbvx6zLIuoiSI
         WVCGBrfEVgdRVElJdwjzQHfFrQ9QRp02WSS0bDp5FJJLD6Lqq7CT61yvZz6juJ9lDFbR
         /cB05/eV7lGP18R1m7an1+6IARqm8Dys1r5rmP4GhE4TBafiAD9uehDWH+RTYmRadAkf
         ZZNg==
X-Forwarded-Encrypted: i=1; AL+hErEtI21HIdQWGcFjL0wUJo9LW4e0tAdRcxeqGVtJE5wLFnIPnIBorVWFzXbKuxTQcuNuNLPrL0/QyXbcBfxZ2bi/@vger.kernel.org
X-Gm-Message-State: APuU4Z81EEVpmGDVZPneuwoRijYcoSc1ZsVtYpfOxbUBKUHZyTCAavVe
	MLmrR8ielSx7we6BboJ2qz1KWcasZZDoz7oi17GLvT0q27d5NUgHjIMR
X-Gm-Gg: AZFdTZd96TGOhEyrztafQLZhQHZHgFNICIJpkUqa4l2txxLh3QFPYrx/d2V7nM9NLmA
	rTsBWXVLBlos90H0hL0Fc9cnivjpWc8OXp9pqe7k2ZFvKDfUafIkYN1GCPtmIr3MwaWJnQh1Sq9
	1tmLck460vaKjUKEwF1z7bTR86Gbc4UCVrEypq8k1PlZM/xRz3frT/bqVwCS96iXRq3Fv+gATVb
	ACm9lXl4FKIMcxk60Wuey0F/WhpLtHKmqqIAJe6Pd526ug8wINSZF931xwYxgJEXSyPtbYoocBz
	m9FDxYU6DhYBgJQrygjMK1TZF4DX2Mw8ysoCHUAlgLoVMwwq29EbYpG1euicGb6INnYNbG/0sjB
	QjN7QIyCrb6K5cfan5z0VG1+0Gekw6JcrzJWJAQ+wiHNbYjszYC2ZK7qt2fsyz7r8i2OaJUPlu/
	mppS+TUUHUvh9n/1s/TIRrFmAXdTywFBQwXo763ZkphUm7A9DMJsXaYRwsRHjk+/9vgNa0IHlKj
	9f0LB8hTKFuDVlubzJS0YGLTvxFWId2L3oegJy6/cLVpqjr7i3Vwh7THy9qVAybAPV9688VqLTB
	GKdFpqP5nD4nAHSCddVGRD5DDekqg4fh/nEdMD7r6JaE28T9c1QdjI6ArtKyGcI0HSZxEGkS8Jo
	76FxPsXdPvpLf41MzCOKQPjnrUoZD2Yu1NbM=
X-Received: by 2002:a05:6a00:929f:b0:8b6:33a:a4ed with SMTP id d2e1a72fcca58-8de2e8bb411mr11881511b3a.55.1796704206036;
        Mon, 07 Dec 2026 20:30:06 -0800 (PST)
Received: from localhost ([153.61.198.244])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de13397305sm7126512b3a.44.2026.12.07.20.30.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 20:30:05 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Tue, 08 Dec 2026 04:30:04 +0000
Message-Id: <DNF2HH0FVIQL.1IAYICOMTTJ5R@gmail.com>
Subject: Re: [PATCH bpf-next 0/9] uprobes: Don't stall fork() when mmap_lock
 is busy
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "JP Kobryn" <jp.kobryn@linux.dev>, <bpf@vger.kernel.org>
Cc: <daniel@iogearbox.net>, <andrii@kernel.org>, <eddyz87@gmail.com>,
 <memxor@gmail.com>, <oleg@redhat.com>, <peterz@infradead.org>,
 <mhiramat@kernel.org>, <jolsa@kernel.org>, <akpm@linux-foundation.org>,
 <liam@infradead.org>, <ljs@kernel.org>, <surenb@google.com>,
 <david@kernel.org>, <vbabka@kernel.org>, <jannh@google.com>,
 <hughd@google.com>, <kees@kernel.org>, <mingo@redhat.com>,
 <tglx@kernel.org>, <x86@kernel.org>, <linux-trace-kernel@vger.kernel.org>,
 <linux-mm@kvack.org>, <linux-perf-users@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, "Martin Kelly"
 <martin.kelly@crowdstrike.com>, "Andrey Grodzovsky"
 <andrey.grodzovsky@crowdstrike.com>
In-Reply-To: <2c336bb5-b497-4b1c-8ed3-1e1847fd5fc6@linux.dev>
References: <20261022015712.1297331-1-alexei.starovoitov@gmail.com> <2c336bb5-b497-4b1c-8ed3-1e1847fd5fc6@linux.dev>
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Mon, Dec 07, 2026 at 10:30 AM JP Kobryn <jp.kobryn@linux.dev> wrote:
> Are there any plans or would any help be needed to move this series along?
> I wanted to share that I tested this series as of e34ea5098071 on
> bpf-next/for-next.

Thanks for testing.
I didn't get to v2 yet, and you have the rebase already,
so pls take it over.
Don't care about authorship. Feel free to tweak patches the way you like.

