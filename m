Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796399988;
	b=wEpS2Shrr8NqEzmaOtX3CibQUdNEqWOsm1ebGuW+uRdrISRhfVGGOlVDRMICtuhV910s
	 NhM1NFCPoCJosXKGZmWB7gwnHI2JcWrTjllOi/aRIbjkflRKSGUpNh8fbXB2aHZfpiujG
	 +7EMfoIjfE0SDwG6c7Zj7IJUu7DHJ2azB7yM/dhCGyGXbFwcKcHeEwYRZuvICOUajGKwl
	 FZNjsAnMa2AC/95Du8zvfHJK8qscd0Rh0FgXtKMsawrksLmySq14pP1wpVVBXQX5O45/q
	 tQHlfnMVI6uS1LSnSwLvdTAcRXZKxWTl78E8vckJ4sPYmJUcNE7SgxwNOs2hGptazJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796399988;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=s8uySvOujxHRqbMuS/XE26/YEZ0rIphncB8y2333cv4=;
	b=tPoezL/iODEAvcltO5l/Nu4i+GUBZuzLN9VHTb9izvokbGXBOoVMkTVnySLohOcGv9ic
	 u2Flw7MaKWe0n7rgfRxtv/pE9bDEmUikBVxmbP4mEI9016NjKQAbNfnWfN7Suys8JCJ7f
	 gtsfqk1Th6Rs1Sa6tzwTkua0tWRZ7up4dkZNAKOCWWX7tloriW6bUn2X/AhEFoifkag44
	 URChmz4a6kyT3u/aKmydZP3X54kDE2bZH6Pys95QoxmrxHqKRKYOxOydhQqpdNBfI7uO3
	 9o8y584PJyxZrPBnUJ+IiHu1bWFDzMNYD/XS7xv1MUM2JRGHKtRrC3DxwEEOHopvtsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RiSgC0OC;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF20B606A32D
	for <linux-perf-users@vger.kernel.org>; Fri,  4 Dec 2026 15:59:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF20B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RiSgC0OC
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f03920c477so10523905ad.2
        for <linux-perf-users@vger.kernel.org>; Fri, 04 Dec 2026 07:59:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796399987; x=1797004787; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=s8uySvOujxHRqbMuS/XE26/YEZ0rIphncB8y2333cv4=;
        b=RiSgC0OCFJfzJ5iX2/qGOrtmtVCuRck4BYRv4+HgI4C1SOhaPNNxLaTmPZxKlXCNYI
         Uj+ILbAVwR58rVgyZVbzTBJKaGgViBMSbuTTpYmXUAkgVPOEbae58n+9R6s74p3y2p2I
         WC14kUinsLOGfBGHJDKCvZJZ7+GxAHgJyXfu8Y95aGDyXV1MABmnVV17+qDjSubaGjny
         JNG9vSmg7LK/pJyXECjYV6gYe15yDxXMqg20ayzCNs9bWHBC5B/t7Undzo5o1QlrU75Y
         hduedOmcoyEP8cghk3bPAPQGdjru/B7ScOZB89tXSAEzAZkf2BtGVLNIMDWcmF2sclfw
         k0cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796399987; x=1797004787;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s8uySvOujxHRqbMuS/XE26/YEZ0rIphncB8y2333cv4=;
        b=qgowDnYB2dHSD3VBcpsKXCIeoUSpSU526OYXGHvWaW2YGXA8IHlnWPA9OhMRWeuhbE
         +lot7zImIQLqhModGYY0e/M6ZpkuXyYxKZt2jwSlfVDnGxD8OsacwhtYbYCIadaz7auO
         cDIDKtNZYqk3rivHiQLavAGvNJsDRw/r7Vwwxa14IRAr3DjDbpCRN+uBMxBJ+1rkrnZV
         l1V7CmhtJAE53CLiFsh88lkoLDag3Ls2mIjs0se4Ht2gB2TUqZaDTNAuAyOWQ9Z0Rlnl
         ckAsBF4DmkF4jxWaxnSYRhTBPEmHThB2Y7I/Fitm2dzozH8Vndh9INRqEwlH9gyQ/LSn
         bRCw==
X-Forwarded-Encrypted: i=1; AL+hErHg+qrU+OEVDzUAptle2emA1t+y1oYODGSJSGp8nnjlZJvFPJV15moscnHbeOdU8y5ZYl6rlsT7JdA7z2mBGPPW@vger.kernel.org
X-Gm-Message-State: AB4q+uHZ6URTlhHe0atLPz3VR7IGjtw0cOriq+ArBB9J2W8wtgOHVue9
	c/eu5TvYG2aIpiRsVibZlF1RIN8S8n5+ZWnVnJ6Ux4c+qLMUB8f8b5Ka27EppZe1T2xDUg==
X-Gm-Gg: AZFdTZfrmotmBvOEaEADmUEThhOWustDxUBWsA/ZKB4DHXIXVASFn0BSVO6Gw+TuIn4
	Ms7bQKBjun/T8HDk0XLjuPwFSedt2a32Y0+Ny2ibGf4uOFlT6yk3RHU8xuu/PpktEJjihMRQRGt
	xtZ2eMLwaImQ3wO13P9pgO7CiK3OMEmQzThMXfEnpVqOR0WJSqycns1MDs6OxsnEbtGNyZhaDOX
	S9tLiqVTVWaYwnreqNqo8E1WKkS1S7jzayjNOl4w5AtZ9TEKpKrQhvrIu6yDo7rkdggasB1jE6o
	fdhITpvNMdwnu9IEhKnq8Fabj/eSoMkzqSiD2dJndpHqPiyuDHmoZq9CsA7NwR4m61J3UYmMlTT
	UExG07AuM567RIl7aB4fhqvBO8BvLtyBzSLFp9FtOzIpwmqoB+RypA3tYwMi1YjLZynaPrNd0mm
	qOvS/TpVMkit95u0tbeqtYP+7R4XYYkJbIgsmnI+EYHIhJZ8WMMpfQCYSCuA6gS/LzKBWDAOWth
	5BvdW8cFJl1mfCmQ2AlUCcRLIOxUEoFZ1lP1KEydeT+R8GV30xejkxVULzvcHOdtBL3VmsVz7uD
	FKmKht2vQY6td8pcjdv3Bhc=
X-Received: by 2002:a17:903:1104:b0:2e6:1c21:158d with SMTP id d9443c01a7336-2f1ba224d2dmr26660375ad.50.1796399986878;
        Fri, 04 Dec 2026 07:59:46 -0800 (PST)
Received: from m3pro ([192.227.246.212])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7940772sm15021975ad.48.2026.12.04.07.59.41
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 07:59:46 -0800 (PST)
From: Harry Bit <idleassetsd@gmail.com>
To: Arnd Bergmann <arnd@arndb.de>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Linus Walleij <linusw@kernel.org>,
	Drew Fustini <fustini@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	soc@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/9] arm64: phytium: add minimal PE2204 SoC and Phytium Pi V2.1 support
Date: Fri,  4 Dec 2026 23:59:38 +0800
Message-ID: <20261204155938.29156-1-idleassetsd@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <0791f7d3-67d7-4146-8f05-b70a7ece1a7f@app.fastmail.com>
References: <20261204005905.29740-1-idleassetsd@gmail.com> <0791f7d3-67d7-4146-8f05-b70a7ece1a7f@app.fastmail.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Arnd,

Thank you for reviewing the series and for raising these concerns
directly. I completely understand why you want to verify who is behind a
new SoC submission before accepting it.

On Fri, 04 Dec 2026 14:09:29 +0100, Arnd Bergmann wrote:
> Can you tell us a bit about yourself, what your interest in this
> platform is and what you plan to do for the remaining device drivers?

I am an independent developer working on hardware tools, embedded Linux,
and application software. My GitHub account is:
https://github.com/LHX369963

My email address was previously kept private on GitHub (and some older
repositories were committed under a different address), which is why my
name and email did not show up in web searches. My public repositories
include STM32 firmware and PCB design (custom-psu-firmware), Linux
USBTMC lab instrument CLIs (such as sds824-cli), PCB review tooling, and
application software (BIT101-dev/BIT101-iOS).

I am expanding into upstream Linux kernel development. I started working
with the Phytium Pi V2.1 (PE2204) for a performance-oriented embedded
development competition, forward-ported the vendor BSP to mainline Linux
(v7.4-rc5), and test directly on my own V2.1 board with serial console
and cold power-cycle boots. I also recently had my first upstream kernel
fix applied to broonie/sound.git for-7.5 (commit e09a197917f5, "ASoC:
es8316: fix MCLK_DIV clearing and 20dB mic boost routing").

I intend to keep maintaining this platform long-term and submit the
remaining device support incrementally by subsystem:
1. Minimal bootable SoC and board support (this v3 series)
2. Core platform infrastructure (pinctrl, GPIO, reset, I2C/MIO)
3. Storage and connectivity (MMC/SDIO, Ethernet/MACB, USB)
4. Audio, display, and multimedia drivers once cleaned up to upstream
   standards

> Do you have a git tree with a complete port that you maintain
> somewhere?

Yes. I maintain my current full v7.4-rc5 out-of-tree BSP patch queue
(86 ordered patches with build/check tooling) here:
https://github.com/LHX369963/phytiumpi-kernel-bsp

It is a working development queue verified on my Phytium Pi V2.1 board,
from which I am cleaning up and extracting drivers piece by piece for
upstream submission.

> Are any distros using that kernel?

No. I run a standard Debian arm64 userspace on top of it on my
Phytium Pi V2.1 board for testing, while Phytium provides older
LTS-based Debian/Ubuntu vendor images.

> Are you coordinating this with the maintainers of the
> https://gitee.com/phytium_embedded/phytium-linux-kernel tree?

Not yet. This has been an independent community effort based on their
public GPL-2.0 tree (linux-6.6 branch). I would be glad to reach out to
the Phytium kernel maintainers and CC them on future series if that
helps coordinate upstreaming.

Best regards,
Harry Bit
