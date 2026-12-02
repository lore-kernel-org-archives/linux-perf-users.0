Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796183347;
	b=K/jTdv1B11i5hm1GW2Q9tqw8j8IkM8KhTFbDxscxKbWymniC1k3/8HY4g5rH0v3Pn5gZ
	 jNk1jlNX5Ijo40P5oRE4UKYIkt1gUqw/pmHstUaLmeurHOcYccwMA9fdNm51a6PuyWyXh
	 E3HNEeovrvB8ekMEev7uJkR/ppEx3b3F4w2jtKHeeBCQjzxto/JGGCTpIN8O7WAjNwoPv
	 YVAYqPF3/rBDyydUxL7ylB1spamCEeWX85YacYOiLzsjJvJyHR9f8t8hOVi2Gs2KgWnr3
	 4v6IguxAtU21WpRWXj6t1igRSP7vt8Av3sFHhnqOpbdloirD+u33vb5vVmzU3/yrucg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796183347;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:User-Agent:X-Original-From:In-Reply-To:Mime-Version:References:
	 Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=Yv7vuCNVjJfwZvjd8TCCfAI+iwXnGHf5gRJgCY0U6oc=;
	b=ZcmCaTruQaZ82zRVeZXr8VVi0kMkBMalzytE+SCc9eb5tcQePcweMmCDEHMFWMThOstV
	 fhzCFMoS7TD87iziyFEVV9ALgIiTVt/BzNLxxD2Rk5Omeot1duZnaXIYC4FoR3Z2HQswz
	 srn34Ryua4ZcWMBuM0TI3yByfqecbr8qPK05yvPXy+E+uRUJ194YUYs8ZP8Hrbd0poIZp
	 xPHpf/DuGQ57IQygsx5FowMVCLQfvF8VaUGrDoLZvvUwmalvb4KpunubxcBb6Lk+CzUlo
	 Ien/wuGkV2Nw+oGbwFrY+IDZZj1uw4M42tBUkarZfozcabw7mTQ9+FqyGSTgA5VQvkA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68519606A322
	for <linux-perf-users@vger.kernel.org>; Wed,  2 Dec 2026 03:49:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68519606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b3402105b9so90984907b3.0
        for <linux-perf-users@vger.kernel.org>; Tue, 01 Dec 2026 19:49:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796183341; cv=none;
        d=google.com; s=arc-20260327;
        b=FsF8QQyo7IIYrvbbOb8TEbIpLd5Q52s3ZZ4+XUfOx6Ve6NorGpLgLgyDJ+WRHdaQF7
         Afes6pnikRU4Q1moAAzpXtxErHrFEGIsbYaJq22htWEqk3FF10KdB16bM2IBLUhKiqMD
         PVy3TTudBo71njUUVOLHnAA7xgXNRGbB83W1Ks7wRdUfr9FLJwmiNQgWAWbYhMYnlfl6
         8E+3Vwim04yPhU2vHfkdYoqnHmS/Hg6VokSElnjpgVs9KQk8cOiawz4oNjd9vV638W7S
         D7oaF/pgJsCCZf9LudwBkJspd4z9loQjNTJqnKbAY/UQNV7xfgCxtNXQkI5AlMWHN4ig
         UKgA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:references:mime-version:in-reply-to
         :user-agent:from:dkim-signature;
        bh=Yv7vuCNVjJfwZvjd8TCCfAI+iwXnGHf5gRJgCY0U6oc=;
        fh=Q+seiSg78WFTxLgG4DGXmqc7XNVY3jFGce4DbdS1O+o=;
        b=fRFxum400m6mqGRBF4sKhdyOzOdppiVNAB2z+XUyGzFSft1f8f8QH/eSrjMHNuumQd
         d0FNUqdYHGshelmZMlEEqrg6ooEyYBNc3bOWIR/JCOAJxLl0B/geS1FPQCyeyOCQ4Jzh
         juzYdLCH6b5eQQDfeAkVXZo+g/RDuEdw3OUe+jBgK0lZC4XkwNv0RaVQa9V9CoLja2Y6
         2F1w1Go3Iu76XeSthUdlfBYHh+dBumlBdAs1y+kPcHzBo/CfmAk4jkU3mY8+5aqJSwT6
         qtRzw42fGGjc6dVCbGpIQv147rsUvHkKtHI1lMYMfVHIMEkDb1YTIq+iZzFw+vUaeJRi
         glNg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796183341; x=1796788141; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:references:mime-version
         :in-reply-to:user-agent:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Yv7vuCNVjJfwZvjd8TCCfAI+iwXnGHf5gRJgCY0U6oc=;
        b=D+25LlHQSl+a/8F/1Yz9m5v+Ek9rWbhs/juc+urKiwmkYlTdS3MBRva12CdnXvXXtV
         KWYBw2LgAfEDJpiQL1ctQRU3ln4QIz2RFck1cbYPkqExyaUyRbn2z3yFXWhxcgpqXsih
         rUVQ4dIrYI6DHRpO3UiF4I55oRlTQdaE3eQCBAr9BfI/HjyQqLighJtMBgx6vNHcufrH
         OqE8WBnURRaH++RLLiwe/ZMcQPlt+VLyr3FZq8naDMJsgv8B6nDSipFX66vLFqDw+Hez
         2r483gyx01aJNI+ZRSEHqLkK9gC8G9syh8la678Zzos/rGMHFm5HTqYK4ZdHfYgozYw+
         gKLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796183341; x=1796788141;
        h=content-type:cc:to:subject:message-id:date:references:mime-version
         :in-reply-to:user-agent:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Yv7vuCNVjJfwZvjd8TCCfAI+iwXnGHf5gRJgCY0U6oc=;
        b=wyFN8r+xv3TDVuMGmZZSB+wvNs97hNF6XMJFf9B92a45MosmfQWL187VjzIxQfOhNG
         wXp/M+qGTXN8j7tXN9U+ng+fGNlfzC72pLY1zAjfv8mOy5U2MF53tDvSoGoX6NUy5pCL
         zY5oRKY3kLuI8YUbWGaOZmgZKY+x5BjWatunpdGW8ILT5v5nduBuA3KNJLtkKLgNYMi4
         0NNUbw1p9s7gPqnYCxAXtyP2khb3P4c2y28OkDXS/LjQNkFmnI31hHi3UohAWM6W43Vg
         jYWGMNHpo+btnfZgSHT7h/J9Qrpi5eeQqDb6JFVJvrACxLnSknANwqXdNdsqj1/4gqIO
         JFEQ==
X-Forwarded-Encrypted: i=1; AL+hErH4dBTjilr9zVDWOaf75AaHwwHWSn0j8FnZ8Vb6WfICnJ3A0YzqJrKgxI2IGbQFkMHU2dkoGIYElw9/v139m63F@vger.kernel.org
X-Gm-Message-State: APuU4Z9GZYnFJhZO8/EyuMtRX/9AweaaUAKNfv6g/2uLvDdskJoI6xT5
	78Qmi9KNIgbahwIo6YtWfD3bUgBhPMr2cRq+TdF2K35vjbqz/pIUtlaoIRYcEV1siL/bGrlW2SV
	ehEbjWjy8v31fTiO9Z8okgucjtnpSfRpnmdTit+nO6Q==
X-Gm-Gg: AZFdTZc3+ibviMtT43TzEkh39Ta+70v2FN4XgjLsdUcvCCiCDHcptN4xtgK3FbTZ8Nq
	0XEbY5DkmyP3tvb53XGzlzSY5iA4TmDGR4gn8CYCKJX7C5jOrK8mA83KivNFk3yRHr3FqQ983+Q
	o/EpDIWoyFy0EmB/z1cSMLYrI1VcNS6UBr5WxsCGH/eknJsf3A+4bVg3Rb6fIrS3XzcGNVQf1PE
	nWvasyNxhCQXEPbnVre4bVqyaBf00i986YxKTpOQXQONS6BMVSUA6l2Fi/DstJhiUJFAKMbMNPl
	w0xY9BRXsRzWKNBLNbJdp8L0F9/HcCFm0my4lKw19k7X/8SWYnShDewykpIqJDqbXqc78qPwjWo
	h7sKgW0Pt7cxOyT8CsNhVzPE5Dx+YjtIMSVw=
X-Received: by 2002:a05:690c:9a8f:b0:8b5:942b:135d with SMTP id
 00721157ae682-8b5942b15cemr76722667b3.58.1796183341268; Tue, 01 Dec 2026
 19:49:01 -0800 (PST)
Received: from 44278815321 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 1 Dec 2026 21:49:00 -0600
From: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
User-Agent: Mozilla Thunderbird
X-Original-From: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
In-Reply-To: <20261119120824.13969-13-zhangzhanpeng.jasper@bytedance.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261119120824.13969-13-zhangzhanpeng.jasper@bytedance.com>
Date: Tue, 1 Dec 2026 21:48:59 -0600
X-Gm-Features: Aa3M54o_WTgpanL-dLuISYpJN9bpyu8qbiQw_ZanTdHMLyGH7DTKrMHf2mkfilc
Message-ID: <CACnXVneq7iv-apbzhTsUotqqOFq9R7Paj4KCYpabJ2fUfvpJMA@mail.gmail.com>
Subject: Re: [PATCH v13 00/11] riscv: add SBI Supervisor Software Events support
To: pjw@kernel.org, himanshu.chauhan@oss.qualcomm.com, 
	Clement Leger <clement.leger@linux.dev>
Cc: cuiyunhui@bytedance.com, atish.patra@linux.dev, peterz@infradead.org, 
	mingo@redhat.com, acme@kernel.org, namhyung@kernel.org, mark.rutland@arm.com, 
	alexander.shishkin@linux.intel.com, jolsa@kernel.org, irogers@google.com, 
	adrian.hunter@intel.com, james.clark@linaro.org, will@kernel.org, 
	tglx@kernel.org, corbet@lwn.net, rdunlap@infradead.org, shuah@kernel.org, 
	yuanzhu@bytedance.com, yang.susheng@zte.com.cn, 
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, 
	alex@ghiti.fr, conor@kernel.org, anup.patel@oss.qualcomm.com
Content-Type: text/plain; charset="UTF-8"

Hi all,

I went through the Sashiko reports for v13. Most appear to be false
positives after checking the relevant code paths. I've addressed the
following findings in v14:

- v13 02/11: Keep a valid task pointer available during nested SSE
   entry [1].
- v13 07/11: Validate the starting kernel frame, fix function graph
   unwinding, and share the user address-space checks between FP
   callchains and DWARF stack copies [2].

Thanks,
Zhanpeng

[1]
https://sashiko.dev/#/patchset/20261119120824.13969-13-zhangzhanpeng.jasper%40bytedance.com?part=2
[2]
https://sashiko.dev/#/patchset/20261119120824.13969-13-zhangzhanpeng.jasper%40bytedance.com?part=7
