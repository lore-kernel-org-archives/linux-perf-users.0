Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796194860;
	b=R8nyHdOGDfjnpYmn0YA1Qs8gNBZbL9quMG4alDWoxTyMnjesYwLiRMwCqFgbATe/Fia+
	 Y3QTLdPOFuVSa1R/pi68rEr+q4PGKKrikWKCUR4U6qHiNon3BQ6/4SFLauf+BItrS4wiF
	 yENSTp+dJ/HAlG1frdOKlJNL2WdvqwBhgbRMWhFiXbHQphFBQU2O8kG/Y9xVxjL7Gm1GJ
	 Rp+iPr7GTZQt3/p5hPBFcJY7OzDGA6KwFlMemHtRPA7A6gknCuv4YKIpulXe1wBT2MhNk
	 tthAjzb3zzVz3ARMFjU4gaPfcflqmypt+XDl0YtgvP5k1fXguXWlrOoNX+MrjsbA9VQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796194860;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Mw3u54M9upMKnOTAPQin/ZVJiGtWbtiuAdgAa3Btsi4=;
	b=BJFFoTXKWFKr55KxWL3o6eILrGd0NN4l5ClJanM3EW6TP01PD4yx532vxKSii/sPzmGh
	 D+sCKlyKszeLaQtrfQFNpAqbJx4VyNhqLiGk3zbVIGjpQfxj40CcrnRytSrZJAQNaSla+
	 KcTQTmS9ulsld4HlkLWqJ/hV7L0A5fZjL0HknD27R0LQI0d/rAmOubQcQJU8VWYMKKUHP
	 WYolXrkFSV4PpPfdy/6dR8V3DIx9a/hhVWMlodM3CnfX7c6u8Kgk70x+bBFWjwZoYvVJf
	 ULhgoR+QCBxn9TZevQywBa2fFh0/tPiCdWWn+bmZ7DYeUFk/2I+pROeJ5AI4n9mOneQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=hcysKljs;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A60C1606A327
	for <linux-perf-users@vger.kernel.org>; Wed,  2 Dec 2026 07:00:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A60C1606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=hcysKljs
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-386c4d2e2ccso13153184eec.0
        for <linux-perf-users@vger.kernel.org>; Tue, 01 Dec 2026 23:00:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796194859; x=1796799659; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Mw3u54M9upMKnOTAPQin/ZVJiGtWbtiuAdgAa3Btsi4=;
        b=hcysKljsHn7ZikQMH4BM1FRW1342P8rx++FyOAxO466TlaUiVlYE0hxV6dK1r/LQj9
         XvdOYOhm2bcNGRUniuEz3IuMvoMnm1mQs/qY/4BrcJfXygg6PYUaRwEwisQ+m/E2jDOm
         psZqZb5h1LTr9sxaCk2FbwkSJbk4k8GctrjiQaxxrVR/2BHT+l+G1OXk5Ju2IkvwI/nP
         wv1PzLptsH/6zVUQNRDc7XnxWNIzmvVOIYhxS9nMexP2EWghkvaTYO44UV5tAgiTfsnd
         ctnvfHfXFnLlN/OPKyLfFoQGhqWjzu1hI+nOHK4jV1dJPQ4Q21EI0PCPqig2R2kFwpbG
         qOpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796194859; x=1796799659;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Mw3u54M9upMKnOTAPQin/ZVJiGtWbtiuAdgAa3Btsi4=;
        b=GJsmVFTARGJcKsAj0pJmGBA+U95wsgzeMLbvCwsdslVu7vDng2sCdm3ieybC0gec69
         CrVblu1Dc/TJ2w/eSF4jchf8g2fLKhfDg+1/xSNon3p1P7hiwz9RczBB5vVTqQQHEwtq
         rJdb2dSDSG2xx6Qo+TjLc4nmBIdlNgoxh1xQCQgdbFZ1OUrH44j4dzNGDOVghCVYvFan
         Nuk7kdPeZVmuoGZrdIikJFFfUC5dvFDaG0Yy5fHcLLRIhlna5xMiu82SSdHWLBLT0qtP
         ePhKdbGC8YSQhAD9qsxJNj5nQPYUhe6D+VwFwT7Fh1E2saE9A3z+10VEZgwvZZS77Yw0
         I+sQ==
X-Forwarded-Encrypted: i=1; AL+hErGAue5RHMYcseTHnPtO2o/fQ4ivhq3hNkD7bNOXOkHUxBVoPwqaji6nQYSAx2Xwz5dMhmzP+aq40hJboofzoTph@vger.kernel.org
X-Gm-Message-State: APuU4Z/HYFcPOKRCfHcSnWpQnyvQadJtFXhbfnscWOMJKeTKAa4NRd62
	D4w6AY7I/oxmt1gebQ6ajXnLaTzH1ShOzRK0bVLDni/MUA0WxggEowl5CV4CvVjDPa0=
X-Gm-Gg: AZFdTZe9FuSFVcEbHh726zTOQxiQcrmlvD8Af7OYK+3Sc0yG9l+cRmrwzpUe9s2nlyY
	EtWxmTyYf9n9r2ZzkQfqvC83wYQZdDQ1P6qBTNJKVWoHlGnFkoyrVGTme2yFbvVsrhzO1D+mUZi
	qrHWAwvI6gyExcDqr+H7kJsPd2i5f7WYowAgmO/blskwyy97qCtLvyVsFk4sGBbj592ahrQAA4L
	Cb7QV3EutOcFXeZ9zLHRoDH1vhTbTFFMWqTnUctaq809G02zbpVYRe/Yaa27M4wPNwdnpgkduhE
	7M6gHoaccEEAFENTQ37BZXVdtssYI4AU3exy20lPOh4bnbcOMhQpuaNYSdc+iuxA+/iMN2X0Z8D
	S/4JbYOuIfNKPOooSy3alWKJOu+Bbwu3recgZD7S32ne9bH3CFNohnjutXptbQK1J3G5Xjfr7+h
	y7hZSCvlB7yXIu67BuL37VUVkACvJtdzKLuulvr6qI+T9ppwvgxP++OrkoeuEKK4qBomuQXJkQc
	9RJY4DHS31jQ5B2tRmGIK8xwe2xcAjJ9iZNGhL8W904H3tyEFSdsRbCcKuzXJ9aN2X0LbfBWefY
	2kq9XFZnCq3dV3ind6yO9D1QbrFQwWDycMrIbGQp0ozZS85eiJFqbHhrgorFPmtYkuZCy0b6HTj
	6UbirAw==
X-Received: by 2002:a05:7300:6da7:b0:384:5885:2f81 with SMTP id 5a478bee46e88-3856c0c7c06mr29731971eec.5.1796194858550;
        Tue, 01 Dec 2026 23:00:58 -0800 (PST)
Received: from FJ7FR2JRQ3.bytedance.net ([122.224.103.72])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566fdce48sm122961153eec.14.2026.12.01.23.00.36
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 01 Dec 2026 23:00:58 -0800 (PST)
From: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
To: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	himanshu.chauhan@oss.qualcomm.com,
	conor@kernel.org,
	anup.patel@oss.qualcomm.com
Cc: clement.leger@linux.dev,
	cuiyunhui@bytedance.com,
	atish.patra@linux.dev,
	peterz@infradead.org,
	mingo@redhat.com,
	acme@kernel.org,
	namhyung@kernel.org,
	mark.rutland@arm.com,
	alexander.shishkin@linux.intel.com,
	jolsa@kernel.org,
	irogers@google.com,
	adrian.hunter@intel.com,
	james.clark@linaro.org,
	will@kernel.org,
	tglx@kernel.org,
	corbet@lwn.net,
	rdunlap@infradead.org,
	shuah@kernel.org,
	yuanzhu@bytedance.com,
	yang.susheng@zte.com.cn,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-perf-users@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	zhangzhanpeng.jasper@bytedance.com
Subject: [PATCH v14 01/10] riscv: add SBI SSE extension definitions
Date: Wed,  2 Dec 2026 15:00:05 +0800
Message-ID: <20261202070003.42491-13-zhangzhanpeng.jasper@bytedance.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261202070003.42491-12-zhangzhanpeng.jasper@bytedance.com>
References: <20261202070003.42491-12-zhangzhanpeng.jasper@bytedance.com>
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

From: Clément Léger <cleger@rivosinc.com>

Add definitions for the SBI Supervisor Software Events extension [1].
This extension enables the SBI to inject events into supervisor software
much like ARM SDEI.

[1] https://lists.riscv.org/g/tech-prs/message/515

Signed-off-by: Clément Léger <cleger@rivosinc.com>
Co-developed-by: Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>
Signed-off-by: Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>
Co-developed-by: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
Signed-off-by: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
---
 arch/riscv/include/asm/sbi.h | 63 ++++++++++++++++++++++++++++++++++++
 1 file changed, 63 insertions(+)

diff --git a/arch/riscv/include/asm/sbi.h b/arch/riscv/include/asm/sbi.h
index fd6266a7b339..eb22d79cea61 100644
--- a/arch/riscv/include/asm/sbi.h
+++ b/arch/riscv/include/asm/sbi.h
@@ -40,6 +40,7 @@ enum sbi_ext_id {
 	SBI_EXT_FWFT = 0x46574654,
 	SBI_EXT_MPXY = 0x4D505859,
 	SBI_EXT_DBTR = 0x44425452,
+	SBI_EXT_SSE = 0x535345,
 
 	/* Experimentals extensions must lie within this range */
 	SBI_EXT_EXPERIMENTAL_START = 0x08000000,
@@ -508,6 +509,68 @@ enum sbi_mpxy_rpmi_attribute_id {
 #define SBI_MPXY_CHAN_CAP_SEND_WITHOUT_RESP	BIT(4)
 #define SBI_MPXY_CHAN_CAP_GET_NOTIFICATIONS	BIT(5)
 
+enum sbi_ext_sse_fid {
+	SBI_SSE_EVENT_ATTR_READ = 0,
+	SBI_SSE_EVENT_ATTR_WRITE,
+	SBI_SSE_EVENT_REGISTER,
+	SBI_SSE_EVENT_UNREGISTER,
+	SBI_SSE_EVENT_ENABLE,
+	SBI_SSE_EVENT_DISABLE,
+	SBI_SSE_EVENT_COMPLETE,
+	SBI_SSE_EVENT_INJECT,
+	SBI_SSE_HART_UNMASK,
+	SBI_SSE_HART_MASK,
+};
+
+enum sbi_sse_state {
+	SBI_SSE_STATE_UNUSED     = 0,
+	SBI_SSE_STATE_REGISTERED = 1,
+	SBI_SSE_STATE_ENABLED    = 2,
+	SBI_SSE_STATE_RUNNING    = 3,
+};
+
+/* SBI SSE Event Attributes. */
+enum sbi_sse_attr_id {
+	SBI_SSE_ATTR_STATUS		= 0x00000000,
+	SBI_SSE_ATTR_PRIO		= 0x00000001,
+	SBI_SSE_ATTR_CONFIG		= 0x00000002,
+	SBI_SSE_ATTR_PREFERRED_HART	= 0x00000003,
+	SBI_SSE_ATTR_ENTRY_PC		= 0x00000004,
+	SBI_SSE_ATTR_ENTRY_ARG		= 0x00000005,
+	SBI_SSE_ATTR_INTERRUPTED_SEPC	= 0x00000006,
+	SBI_SSE_ATTR_INTERRUPTED_FLAGS	= 0x00000007,
+	SBI_SSE_ATTR_INTERRUPTED_A6	= 0x00000008,
+	SBI_SSE_ATTR_INTERRUPTED_A7	= 0x00000009,
+
+	SBI_SSE_ATTR_MAX		= 0x0000000A
+};
+
+#define SBI_SSE_ATTR_STATUS_STATE_OFFSET	0
+#define SBI_SSE_ATTR_STATUS_STATE_MASK		0x3
+#define SBI_SSE_ATTR_STATUS_PENDING_OFFSET	2
+#define SBI_SSE_ATTR_STATUS_INJECT_OFFSET	3
+
+#define SBI_SSE_ATTR_CONFIG_ONESHOT	BIT(0)
+
+#define SBI_SSE_ATTR_INTERRUPTED_FLAGS_SSTATUS_SPP	BIT(0)
+#define SBI_SSE_ATTR_INTERRUPTED_FLAGS_SSTATUS_SPIE	BIT(1)
+#define SBI_SSE_ATTR_INTERRUPTED_FLAGS_HSTATUS_SPV	BIT(2)
+#define SBI_SSE_ATTR_INTERRUPTED_FLAGS_HSTATUS_SPVP	BIT(3)
+#define SBI_SSE_ATTR_INTERRUPTED_FLAGS_SSTATUS_SPELP	BIT(4)
+#define SBI_SSE_ATTR_INTERRUPTED_FLAGS_SSTATUS_SDT	BIT(5)
+
+#define SBI_SSE_EVENT_LOCAL_HIGH_PRIO_RAS	0x00000000
+#define SBI_SSE_EVENT_LOCAL_DOUBLE_TRAP		0x00000001
+#define SBI_SSE_EVENT_GLOBAL_HIGH_PRIO_RAS	0x00008000
+#define SBI_SSE_EVENT_LOCAL_PMU_OVERFLOW	0x00010000
+#define SBI_SSE_EVENT_LOCAL_LOW_PRIO_RAS	0x00100000
+#define SBI_SSE_EVENT_GLOBAL_LOW_PRIO_RAS	0x00108000
+#define SBI_SSE_EVENT_LOCAL_SOFTWARE_INJECTED	0xffff0000
+#define SBI_SSE_EVENT_GLOBAL_SOFTWARE_INJECTED	0xffff8000
+
+#define SBI_SSE_EVENT_PLATFORM		BIT(14)
+#define SBI_SSE_EVENT_GLOBAL		BIT(15)
+
 /* SBI debug triggers function IDs */
 enum sbi_ext_dbtr_fid {
 	SBI_EXT_DBTR_NUM_TRIGGERS = 0,
-- 
2.50.1 (Apple Git-155)

