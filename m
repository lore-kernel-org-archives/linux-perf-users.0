Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797481722;
	b=JZW704PgPOR/yPKC2jQLV5SQsvWFbvF4xoZ3/HVnR5sRlqcldkj8z0IK2U6LNFIDLwyg
	 bGVca+5+vzHenssatCaw4dpWzecrOPPDXdEzCrmURzqNwTTIqQ9geOjMWXvJbnNSQkV+T
	 pA48sJjEgQctidHQOOkT39ygu4PlguQVr95TlQ7rUMyECa7Q2Y2EllU1Ef742nQvBXQN9
	 I6K1mp8CZaL8L0C+RlIhi0S/+fv3TYP4w9GmPnIt0XOj7HZZLnupwNaVo7cd+DiD/y085
	 8myoEzNbq2qnnCQlT4Me8Q17X6wqYfLKGhBtWU5VGVyoTkD9E3CAd3KOC2396OxcgDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797481722;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=jFajyii8eviniUb5QrANozhnwoXic1IaYE35mZfvH88=;
	b=ldCgKhQnnOQ6SniKmQmGLywsYcPJhapj10H3NJGbEdBt7/9eluJUJWemc+Yv27HjSN03
	 uG2Kve2YLVsL2qSkg252nw7Hoy/18wvQmPjKQZ9lcjedvLFkxAbkm1BOgZhhbVvyZK/SZ
	 5w0vijM7w3N85SwqTli4DAe01x2xXSpRFB3aeqeQYJik2on3jJcbvsPII83GH8OzLM7nq
	 +Hue5WYGqk1VeHF/SIDjebsB0wioneVe7+DCvmzEGqgiz8tUAjLtrTqrlqvN8Yyc+XDwH
	 ZTBoHFgTBJc5RwvmOf4zaa5EUPVq0KyA/afSaBnxBILH6QWdV6EIxu3QB2ChsSVxGXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="poG/YkpD";
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD140606A31D
	for <linux-perf-users@vger.kernel.org>; Thu, 17 Dec 2026 04:28:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD140606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=poG/YkpD
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8dfe501002eso209509b3a.0
        for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 20:28:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797481721; x=1798086521; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jFajyii8eviniUb5QrANozhnwoXic1IaYE35mZfvH88=;
        b=poG/YkpDoDDxwQMvUgoME1CN7cbqJcqNbqLM3pAV/dIFyDI5kAmPfZ82IfRR32x1or
         prE0rvbL6Igeq70/lCyRbQfcqSgf2H2vp7nI4ugYOYmfn0O/+sMEnHgLdITpbcBNXyCY
         s/cDAP/buEgf/qulsjWOhDBhNFZBfbOOUhnqyKg6isDxHatX8MwUQvuu99yOlZFqEpAf
         ACMG406M/klI1pIO8gpRnhHjBKXNL3LJrPmy3daztTPqb1mHlEMtPts02mJpWZyTkzIp
         BiW6kgXncCWZGRyAKagNFNFubnG4cLYqqn23mrrC641/TrrH9D4l6GyV/MvBSqhBm80/
         9XzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797481721; x=1798086521;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jFajyii8eviniUb5QrANozhnwoXic1IaYE35mZfvH88=;
        b=CIpIMstAyC24/GVSNJ/CNFl9mIJCBWWLVIopdgM8ElcTgsakk3TPWWXBLE8cCE7d6P
         nRUkx+GT4YDEQKEtKo7nDzQApu38S/EtH+DoPVDQtZ5/0h7v0gHAz4EW6xx1bq33eyBk
         oQTfmE2TyYPL32UZCfcgS/r13NpYIp7iRkiXX4fwwL4hJgHwUH+9mIN2x5yIfWsfF5G7
         zYM8b5yYJxOcuGDOCcX2T7A10o/TU3I2Wgd/dZw4eVp5WDRn0UDUG61gdUOfkkppCuOk
         Zx5Lgc1FbKZvXpskpYI43WHtttYCBhoYMnQPuwZ+9v3+BarWjJRmrcWWxFTlPgbTwNPa
         90yQ==
X-Gm-Message-State: AB4q+uES1Xzh5tpmhCrS3OIa756tDZJjmkNS6SSTNk1nnTTf5fwkcDdz
	3/amZQB1E1/AF+6mn1tIUW/6Si6/QXirmi7iPGB1NYYqrsOrz3A1Aa+qu9/5HA==
X-Gm-Gg: AZFdTZfgj8h7/j1xw4/ce7iYx8TS87xLq3EvyFWVeTt/SdxcJakRVujGSihoe5oq94x
	2OMXJceM8Aft8GHWL4BBde0VAlY9oe7d5Ov/2OErPXgosWdGrloiGYc2zjHLJa7tkjpPbU8np9z
	Fj+MbMyDhxTL2R18JTydvMxu2uAPpX9s3eR8b+FL9oWIuwXs3G6fA+mGp5oceQfczfDYIuzxP5F
	Avl5TDvPnKoTxXq+7IB0JWD/R9xX84s0yZ3MwlluWWNT4IrgzSp+3kzFGs6i3wIl5NHcs3UmYQU
	57fK748dXb9GvfODk1BSZFuDS7pnVtS9GjVaEK9irNFmh0+gDx0oskrASQG+QTCMH0lWT4CjTLR
	a+o3Lhb0BSIsi9gtgrLKKxzPcfgf86/NY2lkQiYgM/wJumWEZGN96hny66qvPKljNZcJwQpIW6S
	BxJ8JvtIXGvwZzJeb8S6SUB9AOanwq6zUVBPV6Rm4SuhDbnyFZJknrsbggNeOoNj82Nq1j/n16B
	KPJbebJIKbgtCzDc4y6R/W86vT3mZDgABythh1jU62LfBmkgAFIGfjYGSA/a3nNw7Q/CzSIpL/3
	O7syDyop/kFF19yzmSAZE3bS+sZEU0E8RDvAe82Ahelyxm0xIAFzYaahMi20g68BkuhDxw1dVHi
	OjV2P8kI=
X-Received: by 2002:a05:6a00:1787:b0:8a0:1acb:677a with SMTP id d2e1a72fcca58-8f212b9bfc2mr414674b3a.57.1797481721048;
        Wed, 16 Dec 2026 20:28:41 -0800 (PST)
Received: from dong-hd.hz.ali.com ([47.246.98.213])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703cd4sm6782317b3a.14.2026.12.16.20.28.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 20:28:40 -0800 (PST)
From: "dong.hd" <sakamotopika@gmail.com>
To: linux-perf-users@vger.kernel.org
Cc: acme@kernel.org,
	namhyung@kernel.org,
	irogers@google.com
Subject: [PATCH v3 0/3] perf: Unmap rotated output files after build-ID scanning
Date: Thu, 17 Dec 2026 12:28:15 +0800
Message-ID: <20261217042818.923959-1-sakamotopika@gmail.com>
X-Mailer: git-send-email 2.43.0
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

When perf record scans rotated output for build IDs, the reader leaves
its last file mappings in place. In a QEMU guest, five SIGUSR2 switches
left five old files in /proc/<pid>/maps. With the reader fix, none of
the old files remained mapped after any of the five switches.

Patch 1 drops pending s390 CPU-MSF buffers that can point into the
reader's mapping. Patch 2 unmaps the remaining windows on reader exit.
Patch 3 checks for leftover mappings after successful and failed scans
of both single files and directories.

Changes in v3:
- Address Sashiko's review of v2 by adding the s390 CPU-MSF cleanup
  before the reader change. Keep the per-queue logs open across scans
  so that reusing the decoder does not truncate them.
- Patches 2 and 3 are unchanged from v2 apart from renumbering.

All four mapping subtests passed with v3 on x86_64. A separate local
test exercised the s390 CPU-MSF callbacks with synthetic AUX buffers,
including repeated cleanup, queue reuse and log preservation. Testing
with a hardware CPU-MSF recording would be welcome.

Changes in v2:
- Use a temporary mapping to identify each input in /proc/self/maps
  and provide a dummy event attribute, as suggested by Sashiko.
- Include HEADER_NRCPUS and check for incomplete reads of procfs.
- Add the missing sign-offs.

v2: https://lore.kernel.org/r/20261216092527.2578238-1-sakamotopika@gmail.com
v1: https://lore.kernel.org/r/20261214074734.3343156-1-dong.hd@alibaba-inc.com

dong.hd (3):
  perf s390-cpumsf: Drop queued AUX buffers after each scan
  perf session: Unmap remaining file mappings on reader exit
  perf tests: Cover session reader mmap cleanup

 6 files changed, 267 insertions(+), 11 deletions(-)
 create mode 100644 tools/perf/tests/session-mmap.c

base-commit: 09a36f3815fa2b8b490d085bd52abe1817fe9b25
