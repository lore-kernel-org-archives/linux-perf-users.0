Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798104226;
	b=j45BoHrGidzDXoVqBkLa6znCsmpelBHwUF+YzPbt2w4/1oNvk0ii8k0bZd5KJY5o1CjQ
	 K0wGrzu8hYOxpll1vJJPfMZFDSdwBCYf0rXxLQpPr5rSBmYllEgtHsZmiwWf2aH8qpgoV
	 1bB4MjQISOwJPUK0yd2BVkXgLPLZeWMhtFDqteuW+kwHHd+uDNvoeM2xcviKzQSUPGPc4
	 HniMjfypnPuMf84OlsI7qY82p//EKprx/eb+w4YvC87nhOqGfidq+oj4U69kJUsETI9OH
	 XC4RUZM7pKe4rd5tH4IUpdoN0u+gnuU5HMvYBpCEIySa/wXLGEIiWITq4oIahbqPX6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798104226;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1L++hJAkrcFzqM1CtM3nqlXyVWqerFdQl77ZtaMnqgk=;
	b=t/5yTMMgDg5YgXpHBBcHwAMJshJ0OUHWUwtAhNL8gKMTJsAUnKTDxDqKSLtJ/bp3/62l
	 r5V4lTUPdF9UcPfNwtU0/tA+iZ3264v8rw0BnvestzXs1RX5HEUtpod3t6bh9Kym1vElI
	 b9nEFKsnGaxcL0tk+AUCiAr4CepGshjDYuASj5MuF5W8XQ5naKFZwAJb0ujOdiKRJ98l+
	 rs1icbuEvVpuw4be8neJTD4mhTKqjCugvU6oBsj5CqRSrRl62lHX2djnGsu3JZac/cE6y
	 2EBJVOQJAiDEDP0xDyA+71TAnIgSXuARzArmVXZFuvySTIOZctYyyJhkl/hAr4kdjLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WunNKiTV;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19AA4606A320
	for <linux-perf-users@vger.kernel.org>; Thu, 24 Dec 2026 09:23:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19AA4606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WunNKiTV
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b9b78c0fffso1606758a91.2
        for <linux-perf-users@vger.kernel.org>; Thu, 24 Dec 2026 01:23:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798104225; x=1798709025; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1L++hJAkrcFzqM1CtM3nqlXyVWqerFdQl77ZtaMnqgk=;
        b=WunNKiTVJfSCn1K1qdtFYt5nkLtTHweAjUUkty9Hsl4SG/XeLsIHxWhpJ7lfHjLuhi
         zH56FhVcbU3nsU6RQnwmZ2HZXZi3VrvXJQZzg0iHjJq1FK3aWENkDLDAEFwlgrDyZYG4
         qDHhzmItOGK8YTjD+n0s8skrujyiZ9CFJI7EH2fsfFNgtTqlPZgOl4CnL10z/3moxrB+
         Vhdso3zeQUj6lEWXn6g1504QpieEDDt67Z9G2U26BHslC/USDuBHV/GbV/2zZB/QwW15
         XgP34JWI8YPcyWd6lUXftR3FCYCAuKdf5CqSLGw289qUR+PQx4urcEV5OfSZyoa5678d
         qaaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798104225; x=1798709025;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1L++hJAkrcFzqM1CtM3nqlXyVWqerFdQl77ZtaMnqgk=;
        b=wwiYa7ZVRG9naqzM2TzELcp21VM6YtQAD0Dlqz+nEw0NQp2ZXLvAcOkW2/BnGuQ4yM
         eubwExcYyxANhGsajcMuUMO0lgZuZFfBAs4QSTGeryhoeMWWAJVEdIQyYGNmlnnY3lGT
         0QXPkqHNbMeKIeM5572CTZoM9KF9ao2pWwJ7Xeas39vBjxKZ6538CIbY+2r9i014YZPK
         O8F37JawP5ebF4+M8rbx14QovIqFecLcfRAbpMpZ+12mx+3Xz/fwe7zyftoRTMoYT5ew
         Q2sW3U+bWsRpKzs3GLS3QYj2f3Ufd3EpcwPG+rNRizpkFIy5RCiawTsTA3R6XAZhCxK5
         H6UQ==
X-Forwarded-Encrypted: i=1; AL+hErH9GK1QwvdSb/TZziBh2jde5qOW7fxaLCXWGRjrWQqWwdqkvg+v8UEQKxGMeSV6aTACZ+yT4duPfONN004zzH/H@vger.kernel.org
X-Gm-Message-State: AB4q+uEievFhB7MhkpNe1sFe3iHR6LDBazy0iLZ3LIUcGQguCFPDrrUq
	7XpOwAwunBniWyQOzAgFUMo/6ILopdpTJUBgv7C3A895Ag6S14fvet8zp2z5uQ==
X-Gm-Gg: AZFdTZfA25SX+488y3KLEkNITO254YEzPdvCcYdTUwg9LyCtqBoFvkuJRTe699s6CyT
	mr73JGAc7uM9NW9i/qF0T4QjBPXR4V1ey8lgEsXsC6yERhehR8OEu6w0rhCKjJbn9ty/E6q/zLt
	9IKLkqSLjZ+PBz7vwqPZ1eQ80fvKtaVr0xSBTVzKVtyC6S9RW6GDD/odGSLPII9RKVoEPHmrkdm
	IR7/FZOKxlOKtsBS4LR4ugcdVNy9XFJ8fsYg0M6jxoAUi3i1zV313BCz6cGn+ZIrqZyoQCOamfb
	lqWy+F+UzcIymwe21zzgN/AhBB7nZb59KGKDw+Umju77BUSuxOHwDqvSQPj+2agbua8YwhU3VBW
	8rYUvriZW7+y5uEPO2Zb/hz1NGNuXaO/65YYV1u0rDxdtj5L8ZhYmeQUmmMvwpt1Zai+vyuDJWk
	Yx9v+cV5WmMO2q/Z2jZ7RKSKs9hfUOVV/70AwYx2AntmOy10ATAxf//UF3Jju+sojYUTilDD4M+
	/mIJUStEFtySy+6DDF2V7eLgczCLIMT337Onphr96ZI3IlUE2nMXMOjNl17x2BtAVLtrD9LfGAb
	57jP8pXXguFEjknmwx64fCKoDwOSEBsiBC3grMGYMNQ7YkxKOr0SjJiT9Ro1sTafdlqgKRoZIPj
	d
X-Received: by 2002:a17:90a:da8f:b0:3bb:7744:67d2 with SMTP id 98e67ed59e1d1-3bbbb7e0de7mr7190103a91.54.1798104225410;
        Thu, 24 Dec 2026 01:23:45 -0800 (PST)
Received: from server225.. ([39.170.101.209])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097ed7sm12701815b3a.7.2026.12.24.01.23.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 01:23:45 -0800 (PST)
From: Ping Li <leeonion.muyu@gmail.com>
To: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>
Cc: linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ping Li <leeonion.muyu@gmail.com>
Subject: [PATCH v3 0/1] arm64: errata: Add Cortex-A720AE 4679312 workaround
Date: Thu, 24 Dec 2026 17:23:39 +0800
Message-Id: <cover.1798094270.git.leeonion.muyu@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261223021822.934843-1-leeonion.muyu@gmail.com>
References: <20261223021822.934843-1-leeonion.muyu@gmail.com>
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

v1 is available at:
https://lore.kernel.org/linux-arm-kernel/20261223021822.934843-1-leeonion.muyu@gmail.com/

v2 is available at:
https://lore.kernel.org/linux-arm-kernel/cover.1798027350.git.leeonion.muyu@gmail.com/

Changes in v3:
- Skip the local capability lookup when the shared RES0 mask already
  contains the erratum's reserved bits.
- Clear the event and inverted event filter enables when their final
  masked filter registers are empty, avoiding CONSTRAINED UNPREDICTABLE
  behavior.
- Reuse the event-init temporary for the shared-mask snapshot and simplify
  redundant probe and inverted-filter handling.

For v2, I tested the SPE filtering path on an affected
Cortex-A720AE r0p1 CPU0:
- All six positive and inverted reserved-bit filters were rejected with
  -EOPNOTSUPP.
- No-filter and event_filter=0x2 captures contained SPE AUX data and
  decoded into instruction samples.
- Active same-CPU observations confirmed the expected filter registers
  and local CPU erratum capability.

Thanks,
Ping

Ping Li (1):
  arm64: errata: Add Cortex-A720AE 4679312 workaround

 Documentation/arch/arm64/silicon-errata.rst |  2 +
 arch/arm64/Kconfig                          | 16 +++++++
 arch/arm64/kernel/cpu_errata.c              |  9 ++++
 arch/arm64/tools/cpucaps                    |  1 +
 drivers/perf/arm_spe_pmu.c                  | 46 +++++++++++++++++----
 5 files changed, 66 insertions(+), 8 deletions(-)

-- 
2.34.1

