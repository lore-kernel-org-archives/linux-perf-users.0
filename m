Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796127152;
	b=AHGLLk0rljvA23o+KS9hCYnMHFIVRYBRzgdbKo6/nPeXbST5WBZPPChIAANjFdRjRSkr
	 Pp1slCN09DJxehkn3YlbS42k2s2KPyMAGMQrzjzqCdtwDCTlCDHm0SmkieDagqBaSB2ZW
	 N0UxbcjRPJMV+0pqorf2HobH2Z9f9EchI6fPGGsLJe3F6hPneTOEk+B/5zT9pZq+TkI7W
	 vkGU5tJ+fpm/5L/09r38D2Pn8Z9WC96+QK+kYG3nZ3k585fHZaZLy3fi2g0M5FOZgroKp
	 na+Xy8J+pHoDxcO74upRvXFxXpI8NHOq9apec6yP+3N3zCjhWgejri7QZtnHG3S3+EQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796127152;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-B4-Tracking:X-Change-Id:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=mLkTvcd7RMyelBFgdS+Ay6X1UkWZhqonaPEtQfmBfBs=;
	b=3jAbnFCMwj8aIeFEKN+HSrKtTfnwIoWE34GNUZAvNX5My5hy2Ou5gWL3GYUbSDUgYYwP
	 TBXvybVReBDYF20z0K24m4phHeE2TWY02XuKPa77LgSrvfnKmC2WgxBsSxtypL4qqiwEO
	 MMQ1gHI4ZAtVk0knMJrQN7DNXO2IS6H0RtPKuO1M5/4JADprcEY1KLBYnm6EbUBTK0Hr/
	 OD6/C4o0jDYjF+rM7oC0j5E4QjZbFPsse4AzEeLydSs7pVFHI0CEFFZ44ezQUCJ7j8ZoR
	 kuwIuBiIVy7YmyiySQYoAwAiq/OtEBXVIvh7R7n3ZznRVu9duBdi9UXsFjUqdaAh7pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jqZLoUQ4;
	arc=none smtp.remote-ip=209.85.218.72
Received: from mail-ej1-f72.google.com (mail-ej1-f72.google.com [209.85.218.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C136A606A320
	for <linux-perf-users@vger.kernel.org>; Tue,  1 Dec 2026 12:12:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C136A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jqZLoUQ4
Received: by mail-ej1-f72.google.com with SMTP id a640c23a62f3a-c51314820bfso610792466b.1
        for <linux-perf-users@vger.kernel.org>; Tue, 01 Dec 2026 04:12:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796127150; x=1796731950; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=mLkTvcd7RMyelBFgdS+Ay6X1UkWZhqonaPEtQfmBfBs=;
        b=jqZLoUQ4rWZI9xbYSj+htpEw+y7RB2cVmd6HP7LtiQwGZsPSsBlSFOKC127O/SPytf
         PXj1pUbZ23trJ928dlX5i0CF44EE0yUraIQgftFOyFB6KdTT/8hh74aQ36QSw+eAlATm
         LO1mqltUvZHBw2Kfl+ooqdkbRPZYpiqW0YA3tgQIiVPJSHDbtrwxgI5kSPrxhl0oP/jx
         wPSbOKs5IpRtJPgSgbZARc0tekhHVezMDbgeRA72BfLfJp82/sEjCT85RZcNp6imvaYo
         hQCQowTZc0fr6guV/EHYL1GJ1HVGwz8AjroiqQJ8U7/9f0uXQUvsk6Fy6bortIxKZuq9
         0TyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796127150; x=1796731950;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mLkTvcd7RMyelBFgdS+Ay6X1UkWZhqonaPEtQfmBfBs=;
        b=YfAFzDbxB6siuLaRdckTK/61vzlsOOITCPmlWVU3/xcju2eAv9HOm43cQpBAN3DlLO
         /8nqTegVWxllSup2HcpZfnHup+ovyKDHCFShhdF9yhrtcsyxskJRKnrDIfQ+idvbsevm
         sxf8BhvA651HFgsArrCX45k7NIUXtqxtRxbqHPDJ/v0O2O40iJvlP3ZbEWeWNmq4JpDP
         WSvQsHTtB77rX8JubbrTK3GnPbaLiV7yJPeSFz2S4UXaX9IEpdXuefaS5RADV1g1HCFr
         s8gSAKPchpc88LE9idecFf1JzRoeS9oH3yM4f5ScVJBgOcagsoX3Pt146LyVcgOQG/KV
         2AtQ==
X-Forwarded-Encrypted: i=1; AL+hErEPfdPnZ2W5Jh5stuMLPHdTlzmXUbkDpgpo5KrK7MtB/CmKSGZ/ZQabB6iXyDcYgGNz99fF0GjvDKDIsJodcgLX@vger.kernel.org
X-Gm-Message-State: APuU4Z/SHAVzN2q0Y+rmeuCc5sj2Y85OWdd9ixm9rFplV1eW0UN/Adb2
	LvSPpvK5Y9u61f+BYpE5d7GcOnDu6Zr5h6+yloKvJM1BqxGhVwCqHhaxTEE0Rouu4tg6d/3FZRN
	4Lw==
X-Received: from ejgy9.prod.google.com ([2002:a17:906:bc9:b0:c2e:8823:1722])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a17:906:2445:b0:c51:257b:6c3e
 with SMTP id a640c23a62f3a-c513a84d6dbmr2352026666b.10.1796127149957; Tue, 01
 Dec 2026 04:12:29 -0800 (PST)
Date: Tue, 01 Dec 2026 13:11:49 +0100
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAIW5DmsC/x3MMQqAMAxA0atIZgNtB0WvIg61JppBW1IRQXp3i
 +Mb/n8hkwplGJsXlG7JEs8K2zYQdn9uhLJWgzOus85YTKSMSeOFx0VomBceluC491CbpMTy/L9 pLuUDUXrbNl8AAAA=
X-Change-Id: 20261201-perf-prot-mte-0ffbf9bc2f7a
X-Mailer: b4 0.14.3
Message-ID: <20261201-perf-prot-mte-v1-0-4dc4e1da7460@google.com>
Subject: [PATCH 0/4] perf bench mem: Add support for PROT_MTE
From: "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
To: Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Ian Rogers <irogers@google.com>, James Clark <james.clark@linaro.org>
Cc: Ankur Arora <ankur.a.arora@oracle.com>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, 
	"=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>, Catalin Marinas <catalin.marinas@arm.com>, 
	Ryan Roberts <ryan.roberts@arm.com>, linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

This series extend 'perf bench' to measure the overhead of mapping MTE
Tagged Memory to userspace, which is useful when evaluating the impact
of a change to page data and tag clearing within the kernel. It adds a
new --prot flag enabling callers to pass PROT_MTE during mmap().

Note that memcpy/memset are also taught about --prot as a side-effect.

As a result, users can reliably measure page tagging through e.g.

  perf bench mem mmap -f populate --prot write,mte -s 128MB

Tested with arm64 (GCC) and x86-64 (GCC and Clang) builds.

(Applies cleanly to perf-tools-next at commit 4a7008f739a3)

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
Pierre-Cl=C3=A9ment Tosi (4):
      perf bench mem: Report why mmap() failed
      perf bench mem: Pass bench_params to bench_mmap()
      perf bench mem: Add --prot option
      perf bench mem: Support PROT_MTE on arm64

 tools/perf/Documentation/perf-bench.txt |  21 +++++
 tools/perf/bench/mem-functions.c        | 135 ++++++++++++++++++++++++----=
----
 2 files changed, 123 insertions(+), 33 deletions(-)
---
base-commit: 4a7008f739a30ee4c22d9f21af362a5128f2628d
change-id: 20261201-perf-prot-mte-0ffbf9bc2f7a

Best regards,
--=20
Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>

