Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796055657;
	b=OX2/jg+bYGCob8HeBY0HM8DiM9/wEWjSj7mPRIya1OOdPnEIh+pOMDhfq9cIkovAexY5
	 KrJXUnzHWPegfoZbMirYIeo3Tf8TALhMJ7tOBcOzujxl8h5CFBtwDmLSOPR26vcWbNtfJ
	 0ykNow8mriloiiK5HRbntk0J2753dLrwaPoMd8L6P1zU27jMTRzO9+IUpAG2L3PDCfTfg
	 Xw0ZurOxJ/jFQXE4gaDMX1mz3bPpE7s01tQJS4jWaeei6uxqf3YumiHWFXWDQ14M6FgFh
	 Pf3KkOKZnfynnUL5+GSjrVT3WfGpvyRKSiqp8OlAAHAGW4CQTsA6hD3zLjEq8z/r14w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796055657;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=MOfxGf6VI0XFgORwKZ4VAu9VRsFuW+8VNl/VAJYJPIE=;
	b=VkpQpmT3kHC/SabLDsu9NZ4R04GQrs8e/xVxyDdpFF35DnhNsZDxQUHIxYM3O72U/cr0
	 GCxNxFyv57GtEzwqUlPiXLrQCEdWhQvpWGpjRxkw8Zl6JvcY59cKKfDY1nYdnQ1dq7LnK
	 EyZfcxaAXuwZfaAH5NK/2xJFVPAHNE9n7LMfySW35nr98veZtsHEYeOK9kg4O1D3iL6OS
	 Sl3zqKXOEAyVtof+ujA7sHVb4T8KsB3HkBiJKfyCXy5GuWKktSYJqFyvFZSrYqENViR4m
	 2HwjShbRcvpr+IbgV+ID5tGp2n/cp3yCeQ4AwFZgqPPllsxCDfyTGTm0XzcRPfO5fjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=sE9C2bVD;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96F91606A31C
	for <linux-perf-users@vger.kernel.org>; Mon, 30 Nov 2026 16:20:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96F91606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=sE9C2bVD
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb702a7548so97572015e9.1
        for <linux-perf-users@vger.kernel.org>; Mon, 30 Nov 2026 08:20:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796055655; x=1796660455; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=MOfxGf6VI0XFgORwKZ4VAu9VRsFuW+8VNl/VAJYJPIE=;
        b=sE9C2bVDXkww4mXS491Ild3GNrKlTU6bKD6OOJCgifXuLQ3z2kQqypHvWuYhQwqiRw
         rUEf2tFhFY9DWMHh5tOm4juLJJ4H0ekjSC6Nz/BdQqKs26hcIBVSnTbX42kgQs339W+K
         YQgmrfEdsK1kC57RTkTONZfnd+hCKDZmzQTBARJXcjKXSGHs6OSD5vwFda825JNC20f3
         htPoy6gHOTbq7cAinuijngWRyRDPU1SMaqGIbjyzMtfs5VQK91NyX65c4r3mczaRFsO7
         We7RccsbBILPoauQxF4hZUwa3mM8u+71VUj5V4Pl9W3UxI4AKxB+CKJnMG9deLGn2fKB
         0Tcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796055655; x=1796660455;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=MOfxGf6VI0XFgORwKZ4VAu9VRsFuW+8VNl/VAJYJPIE=;
        b=dNCwbgrOt8l/Ccg3+PMp+uRE2zbsbm+qTo/DZXgRU69g98eIJGC2Q+4DBmyoxYYfVX
         lJDVvqf7r5Hm3Jr4Nc68iaJhysEbG7wEqWEbG1/+kUU3FFvfKzfXvc6xlTwqwgaSvPO+
         bKIWA351lyvrWg4sqSP+LZQNnW54jCdAqWGuG5eIxk7NMEHIYo/8/yLBZkTSJ+a4RiXL
         LvIK85+x/Hj54o7yH22VupxcCC8YBbVC3OGxhube9Ax6GFPHtA1pjSPf+CjLPEdh4Gq6
         fOVftNoU6wJ4LrY7b/wfoVkzrTqZGyV1XyQ8ym5TeUfk0QUSU7gVOzYq/91PuR9EbTUH
         RtsQ==
X-Forwarded-Encrypted: i=1; AL+hErEBJlNyGKu9PnnzPIgzjDpMfgJGeQ+NyHoDgkuED2YQbkwn4FBKXufcGnknEYbzhHe1h11y5wXf8H3xFb22O5H6@vger.kernel.org
X-Gm-Message-State: APuU4Z+ER4PUNo3jhOygkbVzHMYHuZrgoQ6x8CZkTBXXAksE+DUGYHZ+
	dWo8TRNgbElpG1xmFNuVJ3c4HMHnwjQk6DTnMhHzBsm7sIfiW5p0weKMTGfAJHY/20E=
X-Gm-Gg: AZFdTZeVVCdt43rbZrSVCkulEL1zTlur7Djb/y0C+8FDfC+zMeUvlkBXkf/tman2FrM
	R9x7y87spD+lApNyGFzxUIPw1l549YF3mpnzZceDegHP4Q1PSgtKrR5cQv0af77J266c244lsKD
	tW109wGR5FTRJ8pblpY8muq8jfQp7xR9tcjC93lFWJSDHu/lHFMgxiev1d2+QLIa31ByMCiCDcG
	nZSxR2NlCD5YfR1U56c3VckG711/KYqJyiEPPOvqF6/lffEpK/g6PiXzNOZB6KBgRsJ16kcQbb5
	U5lmSsKUfE2qAhfmMkGUBDPUYGtUnsaHoj0T04TleH5CW/jP4cWoMabUTQz0zDY86VRIB6m6XU+
	7qCmZrTHyD8wUkkvZKUaVzYFTdzULADTmhgoGHJ1qTI4A5MiFB6DFFr7A0w+nk+kkxJiAfas4Cf
	CduvwlzzBed/3J3tdQyA8EjFRttvNuW6eT3syf9VeMj1SVA3ljTwZlmJc5WwsCl6Yl066FOrB16
	/erqR6bUbuHhF9PRoOKV38O0Xz7qhS679xyY/4RbvU3K9T6u4MS5IDP+rT5IwzTW/G3NxQRhQbE
	5qmHmryuJ9JNGhtb/Y3e+FwmLPXSYgYLTw==
X-Received: by 2002:a05:600c:638e:b0:4bb:6c5e:b006 with SMTP id 5b1f17b1804b1-4bb887e265fmr647588895e9.3.1796055654983;
        Mon, 30 Nov 2026 08:20:54 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa397asm66295253f8f.48.2026.11.30.08.20.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:20:54 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Subject: [PATCH v2 0/3] perf: arm_spe: Add support for a 'software' discard
 mode
Date: Mon, 30 Nov 2026 16:18:23 +0000
Message-Id: <20261130-james-spe-software-discard-v2-0-0d30ead79c6d@linaro.org>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAM+hDWsC/33NQQ6CMBCF4auQrh3TNhWpK+9hWDRlCmOUkhmCG
 sLdrSZuXf5v8b1VCTKhqFO1KsaFhPJYwu4qFYcw9gjUlVZW21o32sE13FFAJgTJaX4ERuhIYuA
 OmmPtTUQTvPOqABNjoucXv7SlB5I58+v7tZjP+mMP/9jFgAadkkbnoovenm80Bs77zL1qt217A
 zXxfSTFAAAA
X-Change-ID: 20260804-james-spe-software-discard-87691ce1a949
To: Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Leo Yan <leo.yan@arm.com>, Suzuki Poulose <Suzuki.Poulose@arm.com>, 
 Al Grant <Al.Grant@arm.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-perf-users@vger.kernel.org, 
 linux-kernel@vger.kernel.org, James Clark <james.clark@linaro.org>
X-Mailer: b4 0.16.0

Add a mode similar to discard mode that we get in SPE V1P2, but without
requiring hardware support. It works by allocating a single page in the
driver when opening the event so the buffer can still be programmed and
SPE enabled. The same page is mapped multiple times to make up a 4MB
buffer so the full interrupt is serviced less frequently.

Unfortunately we can't rely on userspace to do the allocation because
the existing HW discard mode came with the relaxation that an event can
be opened without mapping a buffer. Therefore adding SW discard mode
without doing the allocation in the driver would break old tools. It
will also be useful for very simple tools that only do raw
perf_event_open() calls and don't want to mess around with mmaps. Tools
also can't do the hack to present a 4MB buffer to hardware while only
being backed by a single page.

Discard mode is used to activate SPE related PMU events so that they can
be counted by the PMU, without the overhead of collecting any SPE data.
So it's likely that simple tools are using discard mode with only raw
perf_event_open() calls.

Signed-off-by: James Clark <james.clark@linaro.org>
---
Changes in v2:
- Add warnings that discard mode is in the expected state in
  arm_spe_pmu_begin_discard() and arm_spe_perf_aux_output_begin() (Will)
- Call arm_spe_pmu_begin_discard() in existing condition (Will)
- Link to v1: https://patch.msgid.link/20260805-james-spe-software-discard-v1-0-0ff0e44c4c92@linaro.org

---
James Clark (3):
      perf: arm_spe: Factor aux output and flags out of buffer fault handler
      perf: arm_spe: Factor HW discard mode out of arm_spe_perf_aux_output_begin()
      perf: arm_spe: Add support for a 'software' discard mode

 drivers/perf/arm_spe_pmu.c | 211 ++++++++++++++++++++++++++++++++++++---------
 1 file changed, 170 insertions(+), 41 deletions(-)
---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20260804-james-spe-software-discard-87691ce1a949

Best regards,
--  
James Clark <james.clark@linaro.org>

