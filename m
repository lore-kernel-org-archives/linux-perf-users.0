Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796019218;
	b=gjzqZoXl0B5yIcAvHLIWOcgfdeJpZ4Mu9SVTjvSTaB0jZeqBLNVhpImz7Z0/2Z6IKHYT
	 kTT0hqfiY5BIb5ELq9JQ1vDr3nQKzLbH2XLBqMS6wlMi98MOdrV9soeVQbEuZlQEOSAXo
	 rlGXJgA8hskOye2SWKRJ5Ky0ymjoAAFGo0SbMtQWUTNSwkWJ0piFoYBsIPcD5nMfpdeG4
	 qy2IY+tg/T0wpcfU7b+aRj5Z1xwiCFcYCVUPjeeoTaV1UyKHRezyW/FGeCzwS6ibF6YnB
	 8IAnwhshmLLGGLSDAdbRKLZMaVE45nE8cM0b3ks/fWcZ+7/wKSZQlKQM/d8BUrnEf6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796019218;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pQvNekDyyTpnxSw7BDEveN/eFnmwM9iY7GVQ0pzpt+k=;
	b=hG9lj00XvlH5YGDeoiSL8MbiDMX3GfwYyprtF36LibFeBmuvuftWOADDel1hMHeI1EZm
	 XKIdQR/N67wHmNXclIWHAwavgiANgxPA+31LRaj7algTq2f9crf0dprm/N3Azc2QeO0zF
	 GZTAgEaJf7BzfHx2GwVDb2z17/yfRndGPapx+BxzUTwpwiyWPDV60otdFfAHfJibQXCiO
	 a1+9VdWOpq2KcBcUHxX9UNT8JWY6o/FWEN/dWuYIR5GREA2Blp03CXZaZKo3vxvpQR31e
	 3EItqXNHcdcWj0tLvwlGX5m/pHmCmRA9UXJwCJdbzUO0AEMpBDcztAjSW756qk3ZbMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K9M5WiuP;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEE2A606A320
	for <linux-perf-users@vger.kernel.org>; Mon, 30 Nov 2026 06:13:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEE2A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K9M5WiuP
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-cdadf7e248aso4450415a12.3
        for <linux-perf-users@vger.kernel.org>; Sun, 29 Nov 2026 22:13:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796019217; x=1796624017; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pQvNekDyyTpnxSw7BDEveN/eFnmwM9iY7GVQ0pzpt+k=;
        b=K9M5WiuPlrePdvHS5WzCVOV8EKEPwpNamVnolZLG97OCaPH3I5+9NOUl6ThqirbrGA
         0J7gS9aQ0qJo9ox+FdVXgFcp+zsRaVhwDBynMBwi3NX8QkPp9L3kV7Jjy98qhbxrM9RP
         riAb1SWwEWUfX+UUXhvdUIGY3FcQSWl5m4+0CFcSsWnXbKd8kUQ7M1B6Kca3TBzBknQO
         z0H81sDLN/N/4/v5ZaWPTWzCFT3vAc+FMnir5mk2RDt0X1jpmRrbSvYfDaKdZicfxuw0
         I2gh6VUJjAvEKH6GENfvRcU27+AkEbEVPEDuTq3/g9Ai8oO7zO+dHlScdLg9Nbm3ZAQA
         zHuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796019217; x=1796624017;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pQvNekDyyTpnxSw7BDEveN/eFnmwM9iY7GVQ0pzpt+k=;
        b=XElbIVYixW2pW/w1bxsvvIkT9oyLWtcuekuhYIopjzfLq1S5GU0bqYOi7gcWVaFKta
         Rmz63gv31FqsI9x9Pmdo0Pmc2kCb63aZ/yjOIWLfSiLTD1AwvoJnioyoFwrzct3CCPY+
         mGFz0V7Ttc3X74rfgu5EaBz5n1uZUDNnm0fsxUBnsWJULPMyjhP3rq5vX05UXSE4TOz/
         4Puc3R9MSvb28/WcaD9I4eghpklxV3f2Q9HbdPwVdgtiQ5izVHsBSfDW/88fu6ejxn+u
         Meipr8A1okEjYsqss6dSXwp68nMkXcx6d/8Z/4WKYBJ6EEpxkR5RHu2Qv2ZlDVHmgvJy
         /ZMQ==
X-Forwarded-Encrypted: i=1; AL+hErEZZbiiufswo+7nwsn2gQyBe7ERzugD0c4Ug2qv62H99S6exT8i5ZIvIn0Fgja6zw66/EOwM9xxsDAw2+3TysLA@vger.kernel.org
X-Gm-Message-State: APuU4Z9FlzlqxJYx3MJ9NBQ/5MBgV6F708WYbkX6LIMzqzYfU9rjau6T
	YYr6f57EuvPUjGTdidyY+CCkXSnqvhlpvg5TUUwBcUBvvX4GTytrHfhG
X-Gm-Gg: AZFdTZcFtS9IaGb2A3jOiAEQwoezulbXJ+tAWWwNdVzJmKx7SOOmo6V1SBTW2YcfI10
	VO+T4j5Tw7xD7bRncykHIG5jDszqwWSvECr4YR0dnKoTMnnAnD/Y6FsmSItENqgevzY7IHYba3W
	IyvvMBlqe5qRKr4WAatt/PoKf+qyliO7QT8f6mWj2MPVYm2jMnM0Oea2N7E5YKAcqsqQnBokFb6
	t05GM6TuejevlNxo184ucpK+nNXkg5HUYAQkaMtLSKgyixu0iVfa4sv6soPT5tipRjgS6TkYBbw
	9O+EuSOIcCcUmiJcWUHwQdUk3hAzM4CzHW7hy7PwNOUUVEwP4pO0NyDAs0w4EneRfB8ejkxW9O/
	ceSAl8gADew+IVUUWq3OSxAuT4IJZSVqxcckZzYOnpiR46AEi2CGF9F7UFSAUK8aR8TZJu41LYv
	B8dOlvvs1AtQbmf+9IlPSSTyWFhmcWbb939sa7sc7cJR3FL6lQFPICP7BzqUPu35xrY0AwZvcn0
	KLOyfnfKHp/2plOUxf0Gx+8lNt6kT2RvE/qhtDCaqzg1XTUgpiDyHFcqXNBeaieMc0EeCZV/muI
	I0S4K8PM2MqFPR4zw3p3aUxN6OT/s4yvow==
X-Received: by 2002:a17:90b:3b49:b0:3ac:b048:fa13 with SMTP id 98e67ed59e1d1-3b41c9beaefmr33572838a91.67.1796019217019;
        Sun, 29 Nov 2026 22:13:37 -0800 (PST)
Received: from server225.. ([39.170.101.209])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b704cfesm19935389a91.1.2026.11.29.22.13.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 22:13:36 -0800 (PST)
From: Ping Li <leeonion.muyu@gmail.com>
To: will@kernel.org,
	mark.rutland@arm.com
Cc: robh@kernel.org,
	leo.yan@arm.com,
	james.clark@linaro.org,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ping Li <leeonion.muyu@gmail.com>
Subject: [PATCH v2 0/2] perf: arm_spe: Validate the filter configs per-bit
Date: Mon, 30 Nov 2026 14:13:29 +0800
Message-Id: <20261130061331.90095-1-leeonion.muyu@gmail.com>
X-Mailer: git-send-email 2.34.1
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

Probe the supported filter bits of PMSNEVFR_EL1 and PMSDSFR_EL1
separately instead of reusing the mask probed from PMSEVFR_EL1, and
validate the inverse event filter and the data source filter against
their own masks.

Runtime-tested on Cortex-A78AE (SPEv1.0, which implements neither
FnE nor FDS) and on Cortex-A720AE (SPEv1.2, which implements FnE
but not FDS): the PMU probes cleanly with the per-register
discovery in place, event filter configs are validated per-bit
against the probed masks with unimplemented bits rejected using
-EOPNOTSUPP, and sampling is unaffected. Only the FDS path lacks
coverage on hardware implementing the feature.

Changes in v2:
- Split into two patches so each fix can be backported
  independently (Leo Yan).
- Reword the PMSNEVFR_EL1 motivation: implementations are expected
  to use the same bit positions, the practical benefit of the early
  mask check is reporting the error at the first opportunity when
  FEAT_INV_FILT_EVT is absent (Leo Yan).
- Group the data source filter check with the FDS presence check so
  that config4 is only validated when the filter is in use (Leo
  Yan).
- Drop the Tested-by tag (Leo Yan).

Ping Li (2):
  perf: arm_spe: Validate the inverse event filter against PMSNEVFR_EL1
  perf: arm_spe: Validate the data source filter per-bit

 drivers/perf/arm_spe_pmu.c | 34 ++++++++++++++++++++++++++++++----
 1 file changed, 30 insertions(+), 4 deletions(-)


base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
-- 
2.34.1

