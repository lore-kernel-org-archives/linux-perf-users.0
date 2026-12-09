Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796784167;
	b=hjBrTi5W3/Eqo6X64pmj8nVR4Wpsoqo6xlsu3Tl7gk23JbU7I8AUoI138t0602CiWkoF
	 9OvHxpL6O+jZdXpmzgG3VJQzcpvbInZmTz3v9fIMxWluGjXi9mTnVXW51t7vMwE75fePk
	 ZFlpBXiPVEVyEPCPdlk0fSmjuspWfZfuicFcK2ar7TwRRa13HXmGFmO8AgRzzX71lQi2M
	 BT+NWUY+QH+foWt4trshIO/x3VHaRSORmMfYbLFDRgQrFejwP/mcpIxPby02t6fXTCtGW
	 5soNMXGp5Hui1JpgD6J6kP4zqCC0p2yLd47hreVnuXuDDCLnMfb0pS/5/XbvZMflIGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796784167;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Cmsk6FWHlaHISPsz9+6VyMD3OQnyVGhCiualu6PNAvU=;
	b=V7unCbk5aGRs7rKZdENey2uNvXVxLOwGHCgR+aTyR/a7Jpt5x3Dp7wqISOxOWOKcDyWa
	 VDdIgvoh3vwbArkUnE9q3nYJDJQHmG8tjsEr97rvTjc2qB33KVtdE0ldg5iOgmKH+fLXl
	 1xz6nDO6TBvFn9o2AERm8Y5l/adWGf+eYZzkExYM9JAMaPi1kklGOPQ/xGFcqMawoE8Dd
	 JhGmP3cGvn6rkrji5ZZ8JwQ6vcxuhFzJ3Yks/MZnyWMLjtsWRZK0pqe6XAs6vx+LokfLq
	 tmYvxZUUUGM9yyS15nJV/c+BsYnXMypZd2I9Lt+zQ5h0ySSoduN/MFU7xUj91B0nJvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="oWm/UPM7";
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AA0B606A320
	for <linux-perf-users@vger.kernel.org>; Wed,  9 Dec 2026 02:42:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AA0B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oWm/UPM7
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-cd6028ff33fso100472a12.0
        for <linux-perf-users@vger.kernel.org>; Tue, 08 Dec 2026 18:42:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796784167; x=1797388967; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Cmsk6FWHlaHISPsz9+6VyMD3OQnyVGhCiualu6PNAvU=;
        b=oWm/UPM702ZnHBRkPPNrViXduGQPwNlpAVoceDRGQmQ5zbHDijFTUlT1EC/8qZWE8a
         tZiU9TfBsbBuL6bzis3P/nowEpigLrgA7xMlmKLPfUrqxBpaNm+HHenZoVnZV+Tbhi6w
         OWhsdMDnPlbf3aADHFyVgQrhkgq3i/ivk22nvfwJbpb4BNgz4Cfdf1N+XZi9vNLnwsav
         hkb64xPtKd6HLbO8ZEKE/XXk4U9LVGLwkB4Y1QPdR/7WEy6D4EHPIVn8tk8t9kP0AEjG
         pouXsHDhICxz9P6lDL/2yw70eJxSkNQ5IQJbh74skmmF+W12Eo0B4rERQQ8TtieYhseg
         dlEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796784167; x=1797388967;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Cmsk6FWHlaHISPsz9+6VyMD3OQnyVGhCiualu6PNAvU=;
        b=nPb0fhFd/THUa6snfYe0YdUlOHogI61snFdS4OYsqMrXu6Jf2is1bHFqpIQDa7J5Ck
         Hicv5CmlVry5RVUsNVNFsu/YoJ7rQOT7uCLFWza0SoDeEcpZg+iELLCvNtoQ4iKkcR5l
         rTehMYsCXj/hOEV7zQzjs62NHsQ8J2T8bTKaVvNNpDs7XdJPDvMZE8embrGldA/egwcq
         XICchDTkkonxI0dAQ7hxwHki9AMJDFjZSwQyF3RsEk7jc97ayRv54rfefVZUDjL3Jjar
         I04uLzy1MoNkSzmPWAyNoXlM+xoeT6PumtBrQ524NB+h8Fc+BNpRXaQ67ezzJQt243it
         /YGg==
X-Forwarded-Encrypted: i=1; AL+hErH3SOXnEVtOmtE4CqZanRRecDHNI09zBVlv1aEm+U2OVfNGl/ejixC46Gc4Ob4l+HgziNMxb7Ga5Hii47gG0gVf@vger.kernel.org
X-Gm-Message-State: AB4q+uGFWOGSHlMeoFfF/qJX5btVOqRlTWLe6KBcGh+xTqv0SwN+THHM
	Uyg+TzySITA5mCSmMoM6wJ51h8z/3Ja79BP1ZZcXJHrELC7bHEx5Eg/s
X-Gm-Gg: AZFdTZemi/OwWXowMoG4nQvkZCdLTNXHRw49ZBp5leYrhnfgCvl0RT+cEdU9fx6Rxz1
	+1cd661SMSf+C58VocSiDZe0ml8shb+l1vvU9zsHt6lzUmKtOEcfLoKLMFXsmu5FRO8LMXLKHB8
	cH1RjCrRrwdqBuWittv85uF7U16s5t6LkGyRsYZvuKF/3jV2Ns32NR32h9/V9d8NOoKMxxzO1vx
	5RHTVMZ6F7XnmkZX+Xz1VzxWqjunbx+p8Pgrih8d0K7rZPVcNPGtaIrJkmuOxRCq4LPO7QjBI17
	wBVh0PDEHEFL7P9pLn5AyMLDxz/yXxZG61jCB8MACu/PPUvcnjxjtwJ9sGwH5ZKHNbYnv9eb+82
	pNjmQP5ghI/ds3j5mGnXkiBZ8JcmYA+N9po+KZHkQSfa3eyNCFBesWNWfc2FgsAk/4mVTTf+sgW
	HpjeqnYzkbjefQz0YHQN5b+zeUrlJrV/K9/sAdTWbIemW/UExAcDm0dTTOzguFaVOc8UvRc/Ng4
	1zOJZMVka73WmQIE9ToBYl6OTdaLMsugCIT04mXDFxf+HDDGUxqf9AZmyHp4R5uItax3y7MVa1q
	rlq0USdLXW+SNv5nRe8a4RMxFHU8NjNASMkWvm1ajroV0jhVtUI0vvxDEHY=
X-Received: by 2002:a17:90b:4d02:b0:3b7:e593:f98a with SMTP id 98e67ed59e1d1-3b86f7529famr1734550a91.57.1796784166767;
        Tue, 08 Dec 2026 18:42:46 -0800 (PST)
Received: from m3pro ([36.110.14.169])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd8cc85sm6772125a91.4.2026.12.08.18.42.42
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 18:42:46 -0800 (PST)
From: Harry Bit <idleassetsd@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>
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
Subject: Re: [PATCH v3 7/9] arm64: dts: phytium: add PE2204 SoC and Phytium Pi V2.1 board dts
Date: Wed,  9 Dec 2026 10:42:39 +0800
Message-ID: <20261209024239.38122-1-idleassetsd@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <179662867069.586375.1845603699771499087.b4-reply@b4>
References: <20261204005905.29740-1-idleassetsd@gmail.com> <20261204005905.29740-8-idleassetsd@gmail.com> <179662867069.586375.1845603699771499087.b4-reply@b4>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi,

I previously wrote the DTS from bare-metal testing and the vendor SDK
and Gitee kernel tree, which carry this mistake. After getting access
to the E2000 programming manual (V0.8, Table 2-2) today and testing on
hardware, I found that 0x30840000-0x3087ffff is reserved and reads as
zero. Listing 0x30840000, 0x30850000, and 0x30860000 (GICC/GICH/GICV)
in the GIC node causes KVM to register vgic-v2@30860000 against a
reserved region.

In arch/arm64/boot/dts/phytium/pe2204.dtsi (gic: interrupt-controller@30800000):

-			reg = <0x0 0x30800000 0x0 0x20000>,
-			      <0x0 0x30880000 0x0 0x80000>,
-			      <0x0 0x30840000 0x0 0x10000>,
-			      <0x0 0x30850000 0x0 0x10000>,
-			      <0x0 0x30860000 0x0 0x10000>;
+			reg = <0x0 0x30800000 0x0 0x20000>,
+			      <0x0 0x30880000 0x0 0x80000>;

I plan to send a v4 updating only patch 7/9 with this change. Before I
send it:
- Should I drop the Reviewed-by on patch 7/9?
- Would you prefer v4 to keep all 9 patches together, or split patch
  6/9 (perf) out separately?

Best regards,
Harry
