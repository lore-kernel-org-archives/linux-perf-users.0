Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798030828;
	b=te8JTnQJN+B2wjotpkgcrNeZzes+Cy8OtDeO7Bx9lHluCEElEFu9RuPtqahy6aLgGyVC
	 T/geR2FMTOtjusI6XABl+aT+M4B9pw+/eNyJyEVKWwddWs2jG26uZovGTAL8rOh2op6gL
	 WwNA9VMw9eUDIEBqwtvLDRL6pR3zuDErq0x7NWjlcj+AH7s0dk12LIBUEWAHc4qVVNpOr
	 3j9QYuCyF1rWizLSd746etLC2/yCHXKbUC6OJsxcFuDjEjvgDSxlFNobpAvrKjrCL2fjM
	 v8odZFk4KpLYz4ZzHZZu8RmdF1atvBqiB/WJ//pd7tCscv65zIsEvKE4Wj8kj/XZ/KQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798030828;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+joDg14uAGwuEWZgFM+cD3Yt8uDNUkhrZiRHic4yS5M=;
	b=lMoKWQ6lRqFUiUkUyKIt5E5XtSdxhqZwmsHxDGqL+Ml8eijDD97HKdM1YIwaRndrKsco
	 jL0yo6fjmF0i15JOugltEV4C36LUhNMGqCbgfPHXl676d2AZpRV3PDjjjLqvvuavfnXMo
	 yAFBrvaGsYxHiq2okN3a+m3AHhptX39J5MYMKFr8mjwdj3k6VhLI6x++ecrp3uPLn9CI9
	 CcKkgw20rncNibFOc7qFfQAa8vSesifYhefOiBfeBMDGvbe7bzrSBnffI66rSn2L2SQoV
	 naJw5Pf+UQb4phFHzexm58XDfT/WSGxDUjCd9RpO1DvaeGl1N5D+ibWR2lroOwRE4KQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PQn0dog4;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D6A5606A692
	for <linux-perf-users@vger.kernel.org>; Wed, 23 Dec 2026 13:00:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D6A5606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PQn0dog4
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8e32ddf6faaso1201750b3a.1
        for <linux-perf-users@vger.kernel.org>; Wed, 23 Dec 2026 05:00:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798030828; x=1798635628; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+joDg14uAGwuEWZgFM+cD3Yt8uDNUkhrZiRHic4yS5M=;
        b=PQn0dog4dqeIJl/X+HCZlCfMXD9ApuZpB/nzVJNsI7lFB1S9ec49e463hh/1PW9J5Z
         wc7gn2Iiu6lB2bF6kgzlclFVDlMutyhOsAHo/pK+dvzY8pYQp0os6Zfmn0CxJOxR3YVU
         yYxcLkbxciq3xqb+s/TxSqHxnBOAnXU31AN3rdCWKBxrfX5UnP+QtswwJuwK0dsPnOjS
         bxL5r8hZ8rgb2p7Ep/O1YP6Zxd8m/eyYtf8K140SXt8Zvb7iyrIH1OLnOppGwH+hPW6f
         eZaJ3R8uIqt86dE4eGD0OEMCIgUzKduGmZECkmE0P+vBrKXLv9pXXs627ZF8cSK4F7JX
         El4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798030828; x=1798635628;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+joDg14uAGwuEWZgFM+cD3Yt8uDNUkhrZiRHic4yS5M=;
        b=MM36BWLfsYCFjPBuwgmGNdHSBznE4rd/AlWMwgDZmt63vIVEgcx8JnaiS3vN+jNmJv
         enK5Z/5M724TNi4xC7X3EUHo5oWaAYDf3OStNUHTvFE79BHD2Ulxu356/TdAyJ8yaEhs
         i7REmlX0XQSaaW3ZgDsGOyIABrddIvHoXurPSwpYo6GpGS2I68iniHVUKjbPjAovofSY
         fbTulWkQzgAq6z+ZdjUyEFmp8RfELrKUBqz3m3w8yTJ895OshbQeN25sKT8s7pDJm2Z+
         YGwwneANepqEqPzxnefwIrYtC7n0kMzMGOplqjTboBFg9nCHxEEmXpn/vcb1CHVu18jQ
         UyEQ==
X-Forwarded-Encrypted: i=1; AL+hErFSDtruyvOeUEolM8lkXl0WWdyLJBXTy7Pb+5wqVdj/sjtzHSoer9+t9OyFGLEyl14hzCt6b2JA2CIQOStS/Kog@vger.kernel.org
X-Gm-Message-State: AB4q+uH0sqoPiyBM4j0cEoibVTdRJBNgLcAzpFn8b3/0kaEHUouALEgj
	T3Dw27EFY9CREKojH9G+KqF0QCiiSIofh2YRNOEpmXlJZ+xuHJ84v1hG
X-Gm-Gg: AZFdTZfCR94celH8QcnTqiJO1pf2T+4mQq0KrbtPMs2+RlctH/q9RX5ODk0pkA2RCIC
	Qd1ARarZo5djvSXmWJbL83lgtdtYloU9OpWrJNaw+P3uOKYn60g1mywaso9dsgbHsrf6TTzBUnJ
	hD+mt/O5afuR1+MT2CX3fL+zO2eMzFMLZbmdweyo4+z3L+jRdrTsZ8Y4R5qwwoHvVTWvlob/6f1
	SnobBpJYwRCDk9MND1uZUMDRSeQBB8XE4DO964yJ8iAC1bQg8puf6FSS8SlHUDEganVHZIQ1HlU
	IwI3n1hDKgCQtnndxv2O+jIFOcWVBJiRAxhbj82QyJx6g/crPMLjrwFyg7XdQnFxGpxj3JsJgq3
	nsqOFGjPO5OIsDGgGa49RJ44vL4p4isirYkohR76Ge3A6plOj2SCUJTWVMZsIR2B4EArY4iecKJ
	P2ueL7AjoImcqZcatyON43MwsBQjOHPYQDKHHvr5rA8FuNgOoTi9trJt9MeWys9EGFqLip2/tq3
	SYmChtK0ahXnov9aimE7cX4lmhlmbC5U+BbD2j2iWllliQ1F0h8dfxjRRjOv5oFH5lNasRX3HUN
	9taeoCTjPovXiKyLkHihD9W2nC0iUVy8K6raJkPmAaHMXjqXxYdADrg=
X-Received: by 2002:a05:6a00:2d86:b0:8e1:e0f2:4f5c with SMTP id d2e1a72fcca58-8f274dfcd9fmr3397593b3a.20.1798030827658;
        Wed, 23 Dec 2026 05:00:27 -0800 (PST)
Received: from server225.. ([39.170.101.209])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626801bsm10888295b3a.31.2026.12.23.05.00.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:00:27 -0800 (PST)
From: Ping Li <leeonion.muyu@gmail.com>
To: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>
Cc: linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/1] arm64: errata: Add Cortex-A720AE 4679312 workaround
Date: Wed, 23 Dec 2026 21:00:21 +0800
Message-Id: <cover.1798027350.git.leeonion.muyu@gmail.com>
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

Changes in v2:
- Use a weak-local CPU capability so late affected CPUs can boot.
- Update the shared SPE RES0 mask as affected supported CPUs start.
- Add the ARM_SPE_PMU dependency.

For v2, I also tested the SPE filtering path on an affected
Cortex-A720AE r0p1 CPU:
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

 Documentation/arch/arm64/silicon-errata.rst |  2 ++
 arch/arm64/Kconfig                          | 16 +++++++++
 arch/arm64/kernel/cpu_errata.c              |  9 +++++
 arch/arm64/tools/cpucaps                    |  1 +
 drivers/perf/arm_spe_pmu.c                  | 37 +++++++++++++++++----
 5 files changed, 58 insertions(+), 7 deletions(-)

-- 
2.34.1

