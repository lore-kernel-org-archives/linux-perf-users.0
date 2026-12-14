Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797212299;
	b=Tf5zla6JfVZBMaCTVVYPsdslpXf6kO8YpmIfHPHrh1Dokx4qhyiytXBbzTc8LHXW1xuv
	 8Nj56ZWjQOQbEAS2bWu8g2wmYf9Np/RWPATMgBp0ljG1w/F8qG7ZLdmRfTOYTPvSoxvV3
	 HMN1ElT0OA3OezA4IINoiwAJL9oMkcPR7s94ZryiGi/ipOytPWFyqdqxR1JOOjqBH6Kl4
	 6CXJWmCcNZrsbbFHYoidGKk9Tt0jsHNQVYdM22TJtuigntFmGA6F7+g6B7bv6YesiXFZm
	 BIT4QwE8v3+lS5RHuLaRBVPVKFoKex3V1qjjOlGVG+E2J5LJdKCet/LKbKjxOTIoySw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797212299;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=99t1PJQXsUEIDvNYlu+9dLeOV7kcbrp8gr1DjYwvj9I=;
	b=W7lmLQARfZIHAUxfDpGQscfcVvcF7yMSYm7vOQK0UNLeJ/hzz238h7IDgq1a8Vo6ZAqN
	 Ia66hdAQVN6boD2Mk2EhJldX+njgY+LMNdN7U6EgyAO+WYEofaW987Q6cp/F6oh1EBwnS
	 RkVlwesr5q9GVeuB+KmRkYO1QkzXVNI6ZRy7RKAxhr8ArjwncOKKFHqZCymNfkGZ5zWTv
	 qtsR95bw3MUSGARWM0joSXpDUMLOP0BVLwtNkx05CV2DZP1ZKx5a2hqpgVckKeixfvuq0
	 fAgywmteYi6uhj0VKusqSqOA+ZIPppxt1vJyu5O6AsTEyvy+ZQfSqIxtTZcp0KLLYrQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cUEW+j8z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFB52606A327
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 01:38:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFB52606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cUEW+j8z
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-55df91cf1e0so236831cf.0
        for <linux-perf-users@vger.kernel.org>; Sun, 13 Dec 2026 17:38:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797212298; cv=none;
        d=google.com; s=arc-20260327;
        b=AdPWPOjbApJ+nR/R7QQl1BzQuYT+b4eeNmPe7woTk2/EHkdzQtJdfChGn6pdLDNmlk
         YeYLePBiW8VqiQD7M+QIS7zm/xiVOMX5TB6QOI36MeHLJ5d31Gi9eJ7Z7iIwyOU0a+1f
         HjvDIBBAn0zuvcsKEnbn73IhZ79gJVgh6Ow4uceM2Y9gWtRzzf7+wIdQgPAK+TcPVX9s
         FLslDMav0TE13QpnwOMv9xvbl6RjXsvKSj9Eqo1XDhX8xljhFecp7byNmKz7AAspjsCX
         g77aI+eHLRJBEyo3ybJKrboYCfsbArMMtLUlyYZZw5OhQtkG11omAUVpUUIA+fWM29LO
         yvtw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=99t1PJQXsUEIDvNYlu+9dLeOV7kcbrp8gr1DjYwvj9I=;
        fh=goQOW6G0zOn1HUs/qDQit1ucwhq3x9XcoB5D9fV8vIs=;
        b=T9CuDlNqq/CteoEV6IUmBYKoYQQ8pDifVGjZlvp5Q7Oh18yQeTwDhHhymPmKfpBEkt
         XstGrbHiy7PCCCiBndS4Cg0w6W4Ko7NomMUTPXZq9ODyaN2YSgxaozkh4aYfUGJFHpMs
         5NP3Xc1BY5C49A+v8Yxm+VtiSPXs8rYg/QdnQdeChpuOj8xvEXgBxBFd5o5G0yXXKQE3
         yOFZIP+ljAgMPIgNqAky0cao0cSOq79VPaVmIk48j8Q1NEypgxQmpvqDcC+Lj3h+P0za
         MXpqUwQrKrJTtcPSmx3tp//KRt5oHcPtL3FGK2hLhJaaV/IsYcrHDi69q6HTBAG3iBam
         oyvQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797212298; x=1797817098; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=99t1PJQXsUEIDvNYlu+9dLeOV7kcbrp8gr1DjYwvj9I=;
        b=cUEW+j8zgvPiURkTKCIuzDqdmrTq3J9qRm89kVZkRcgxxX4/4OlXIItidDhZ7yLIeW
         DxQn0atbc1t0yRtXtMvr9FOZ4+QiNnM5Z0YsHUo0djUNfJhZyYEndhB3AJJvMMmAMLAO
         mZ1vUxVt1TXULMEzY05siYxeT5LsbXZHnclW1x9Qgbqv8XmoLubakERmIjvUs8kvgDbB
         FSnqStr5yJTsxt/qRXjiorTeiFS3ZnterclqClFuGWjHue6FOcNlmTGbeZdQqLKVUG3z
         uk1nYZgdTuVvwi2FkV0ewYrwKpGznt5ynLkei6Zt8w7bnOYa1dvhDPpOyspgiAiLrdFL
         Qftg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797212298; x=1797817098;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=99t1PJQXsUEIDvNYlu+9dLeOV7kcbrp8gr1DjYwvj9I=;
        b=FcVvzByihCx5eAZcsfGaF7Ss0eV6OKk0v7FJYvj2/wyayzNyBzJIgaIqtPUUxszlWe
         tdN4BuIDll98LludvEc3B37N7m+68Mw8oLSdrByBqFMFp7u3tPeJWTf4fGehwLC5AVBj
         Hb+zUyqmpsUqG5n+y4FNfDbjptAaNJdJL2RqNot/pCvfr/oDbly1QPinqJEBgcPCbDhl
         JB+ZGtnEC3/ZnrzAvHN/zL6vJ2X1t13XFVMAsXf902t5oLDgYpZ9XcBXb/xUjVqvvRAC
         20R8SfSe9o4bz72UqGeJardsOjtEH9Q6IOPsc4Tm9dKecWsaX/pFaVJvH/C0cOu0SDmj
         ySFw==
X-Forwarded-Encrypted: i=1; AL+hErEVq0VzVZVzpJJzSh0XEhXE1nvc+mzFR8w6CHBO56TeqgXJJUXfG1FsZ4YCXvSJnudRN8yLxASAouR6dZ+qUweV@vger.kernel.org
X-Gm-Message-State: APuU4Z8KlrR61ArkFyk7Ph7LY1sh+QgWOa8pP3E/BZwvtBR0tSFNGfLH
	Ry9ewdYKSCwss1ay/Ux7Te1gAReexyVZ/JIVe6wqF6BqL4EiwpHYOoQ3tqrsa36mncjMeMN3587
	g0x/hCdX9LlEtf1aT4Xo1VpCoIqpRkvNBSq5TxteU
X-Gm-Gg: AZFdTZeZ00W5N6WSDlZl+v/aXYD80qjqgir0v//ROsOTGFkyY6Yhdugw2tEq7x94f0L
	7a0BLkbc/TZcwR2eetEeAVwAQX6zAePwPZ0BzpnkXBVg5OJBEhPCQNNdKAqN1CodV6NtPzcVCxv
	lZPCcX++ZzFsP9u9O2lIykk5y+VWWhgrvdEP8litGX+a4vQ1Z1ZlSn7W7WPfYML/fkR0jcnGC4a
	3GEFn/sUue6nt39i2p+/IOnq164dmVFyksDIrH/iMn5gRCAC7t89WvUaVjVd8d3dkumePlKxorE
	Nm6q1y8b3t9KhU7tL5jy3qS2kxPeIdwUt40BaVtk7C/ioE8WKlpdbKOBE3JFxRT4tEXOfZiN489
	oUqiRxir8P0fgNktQ18xxKNpvGy4bbaWfLXQwnyHov5BdabWr1VDXk/k8mL+H1Bmiu4/OXkfngj
	evstA=
X-Received: by 2002:a05:622a:1b24:b0:55e:36f3:8152 with SMTP id
 d75a77b69052e-55ea6d32195mr13386251cf.24.1797212297340; Sun, 13 Dec 2026
 17:38:17 -0800 (PST)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261109080126.417161-1-irogers@google.com>
In-Reply-To: <20261109080126.417161-1-irogers@google.com>
From: Ian Rogers <irogers@google.com>
Date: Sun, 13 Dec 2026 17:38:06 -0800
X-Gm-Features: Aa3M54p_3x2lLWLch5P5DUE4ObeCzw6LOUMj0Iq51DSTQfguks3dA9Jbq2q7gG0
Message-ID: <CAP-5=fU8BcGXVUW3J-t+XSR8Yes9TOSopgxiHwnxQKABQgeH6A@mail.gmail.com>
Subject: Re: [PATCH v19 0/3] perf: Add Raspberry Pi AXI PMU driver
To: Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Florian Fainelli <florian.fainelli@broadcom.com>
Cc: Dom Cobley <popcornmix@gmail.com>, Uwe Kleine-Koenig <u.kleine-koenig@baylibre.com>, 
	Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, bcm-kernel-feedback-list@broadcom.com, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	devicetree@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rpi-kernel@lists.infradead.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 9, 2026 at 12:01=E2=80=AFAM Ian Rogers <irogers@google.com> wro=
te:
>
> Motivation & Background
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> Currently, Linux lacks a standard perf-API compatible driver for the
> Broadcom AXI bus-watcher performance monitor blocks on Raspberry Pi
> platforms (BCM2835, BCM2711, and BCM2712). Prior out-of-tree vendor
> solutions relied on custom debugfs nodes and ad-hoc kthreads, preventing
> integration with standard Linux perf tooling (`perf stat`, `perf list`,
> etc.).

Hi,

Friendly ping on this v19 series after five weeks:
https://lore.kernel.org/linux-perf-users/20261109080126.417161-1-irogers@go=
ogle.com/

Current status:
- Patch 1 (dt-bindings) has Rob Herring's Reviewed-by.
- All three patches passed Sashiko review with no issues.
- Dom Cobley tested v19 across BCM2837 (Pi 3B+), BCM2711 (Pi 4),
  BCM2712 C0 (Pi 5), and BCM2712 D0 (Pi 500) on the Raspberry Pi PR,
  and another contributor independently reproduced the v18 multiplexing
  timer starvation on BCM2712 D0 and verified the v19 fix restores the
  100 ms polling cadence:
  https://github.com/raspberrypi/linux/pull/7671

One note: looking at the list archives, Patch 2/3 (145 KB) did not make
it through linux-arm-kernel (likely due to lists.infradead.org's 100 KB
message limit), though it is archived on linux-perf-users/devicetree:
https://lore.kernel.org/linux-perf-users/20261109080126.417161-3-irogers@go=
ogle.com/

Thanks,
Ian
