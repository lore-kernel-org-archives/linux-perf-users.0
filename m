Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797291598;
	b=bR81uoK0YHQovvlMgSBzMgjExeKGqCFQDSHPMG4LKNTe1rEFD6gMSTYVcVeDl+03kpVt
	 1kC54zy8yM4WS3vF589DDirMlbKN5apvmPUz17J77hGVL4/oiZ7MvhdZIQwlbs0/91hGG
	 ZWWdF/HLA91ITSryQaqBIGkDsJDloLSSc/x2WOEjnzTv0MhYgbiyHlLb1WZHv1L0KfWzr
	 eHpzzSIeWALc8r7XkEVuh7xfY/iwKV7fTr1ve/4eLZYyc/uCpTO8OGbniiWasVPHo7c/j
	 CPcl04jpqINILXaSf9VRA2mtPdWBdddhBm6gsJnRXyvhsW8QeOuVW91noiWC5G2e2ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291598;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=vlc2//h9pb5GaelrEWxcVnclL+QrsHlzENUWkUx8w/k=;
	b=heLMmoLQAdS34WhohXkd08o++8dobBHg50GkG6a3UTPXHGAtPcFfJF0ombLjEuWzxt2z
	 zCapNr4DuMfO7acq+SBd/4dHM9m5Vc77o3Px3A8kGo+58JCD04V1pZOSXJKvqnYEtSP2D
	 BQJ3G4pIkbiIau9aJaJBqs8mJ4j0+hsa9G6PBV73gqgvdlPDLcXV0f+CaRZdpbqAaHt8r
	 vgdtE/xNOtJ/CY10WgRS7bmWmnvZv2XYC48vdPsCqDElljoArwCCWOyi835wCDhWUyrbR
	 tp8bPPBpmRiTdR3Tg6BReolzfroRxCodqLjTnUVSY21jhVOtuxS/Hbp74zZEIYEifEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=k7XVUYYQ;
	arc=none smtp.remote-ip=74.125.82.71
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B4DE606A6AD
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 23:39:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B4DE606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=k7XVUYYQ
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b56c696405so420761c88.1
        for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 15:39:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797291597; x=1797896397; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vlc2//h9pb5GaelrEWxcVnclL+QrsHlzENUWkUx8w/k=;
        b=k7XVUYYQsYNosr5OZ0Cf4YXRFXt3qLa3odGGza2IWwSE+F6JGzHaZe+j3rvo6bu3g9
         5BhxlY3bjwdCDpgRghrUV6NSeC5LYbKrLwd0F/OIawIbcMsXRumqU+70/CfuCs8eQRbq
         r387o03vULCQzZcgA1L0T1fz6M2DchtF334lt8IVYaJj6axpJEyh3XnyX9B0cqQguHFC
         D97W+h0zetFThXiMyehQbYaf9r4c/3M08BeOsPq1QOMIS20pQ5xuvO7QjHUW0xfrBUHi
         kB1oEujYKHuWrJMXWNuit+A3Z1LaKTegzYQ7XBNMTd+BKpYHwohoWPVp5oDQLfqkmjy6
         Zo0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797291597; x=1797896397;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vlc2//h9pb5GaelrEWxcVnclL+QrsHlzENUWkUx8w/k=;
        b=Y8/l9Navp1247I13Cv5w2P7Hq8XOJQZgv2EvhvwEuv7WedfBp/o7N4ioa8ltJnYCG/
         ZV7K9jJHo/E8/sqPWjbMT5/fWcbZsOfIRE4z4gcqxMOiNDlBVeu1P6wffm10jI8HSxZ/
         SUltZMvGjMTD4MEMLyg+XOJFqtuO+3C4QUKTGcLWuNeOcq4XGPyUpThdY7K36T1lIN9K
         YdbEHOtTEPoUEjN2g3jQwBjqX6Z6qTJMIg2aMK2PBeZ5yQMg1N7Zlxd/NyLiv8kj/gGu
         akVGxEFYmyX+p8YoZEocitoaUv0WtzVtHeaz+FWGmcltVlMirWZ+zPwxxBxft3otSr7v
         bRXg==
X-Gm-Message-State: APuU4Z9qg6C3L6Lx+lqKT2K8m878uEtl85cWppeoxHZOwJfMmZk4ilRJ
	CcdyTTKOydaxDuDof02qlfVOeJl2IwVPL+MKM94IsDX60xZbxExCkNkzaZnDC9nrbU6pUs0WfJ/
	8/eCrGHNDlg==
X-Received: from dlaf21.prod.google.com ([2002:a05:701b:2415:b0:1a7:5148:9561])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7022:b142:20b0:196:e2d0:129
 with SMTP id a92af1059eb24-1b783b2bfb5mr160027c88.2.1797291596451; Mon, 14
 Dec 2026 15:39:56 -0800 (PST)
Date: Mon, 14 Dec 2026 15:39:27 -0800
In-Reply-To: <20261214233929.2816999-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214233929.2816999-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214233929.2816999-10-irogers@google.com>
Subject: [RFC PATCH v2 09/11] MAINTAINERS: Add tools/unwind/verify_unwind entry
From: Ian Rogers <irogers@google.com>
To: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	jremus@linux.ibm.com, dylanbhatch@google.com
Cc: linux-perf-users@vger.kernel.org, peterz@infradead.org, 
	jpoimboe@kernel.org, rostedt@goodmis.org, mingo@redhat.com, acme@kernel.org, 
	namhyung@kernel.org, mark.rutland@arm.com, alexander.shishkin@linux.intel.com, 
	jolsa@kernel.org, adrian.hunter@intel.com, james.clark@linaro.org, 
	nathan@kernel.org, ndesaulniers@google.com, morbo@google.com, 
	justinstitt@google.com, llvm@lists.linux.dev, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	linux-riscv@lists.infradead.org, hca@linux.ibm.com, gor@linux.ibm.com, 
	agordeev@linux.ibm.com, borntraeger@linux.ibm.com, svens@linux.ibm.com, 
	linux-s390@vger.kernel.org, wnliu@google.com, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Add tools/include/linux/unwind_dwarf_cfi.h and tools/unwind/ to the
DWARF CFI STACK UNWINDING entry in MAINTAINERS.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 MAINTAINERS | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index efab106fe510..f3375a6beb4a 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -9495,7 +9495,9 @@ S:	Maintained
 F:	include/linux/unwind_dwarf_cfi.h
 F:	kernel/unwind/dwarf_cfi*.c
 F:	kernel/unwind/user_cfi.c
+F:	tools/include/linux/unwind_dwarf_cfi.h
 F:	tools/testing/selftests/perf_events/unwind_user_cfi.c
+F:	tools/unwind/
 
 DYNAMIC DEBUG
 M:	Jason Baron <jbaron@akamai.com>
-- 
2.56.1.987.g2ec0ab4260-goog

