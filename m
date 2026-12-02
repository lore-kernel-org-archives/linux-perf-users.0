Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796195019;
	b=zP8k0vEoaXL/MZCYKjku2Cs6VpNrEcoIHKBiWlUo/l9UMKqtVMHeisSMZMuGA2ZJiea/
	 2YhZNiKHnxoLAE3Aa/s/KK2RUwFaMjhWcis+1cAen3UMLZ2WEKOlsg205atYk9RGvnOVj
	 sdDye8gR7yMQ2RmAAnH80quQorBPe7FPb1mSsl2BV5885dxGcwbSWWTFODoYKo/iCRVB4
	 YpmwcZyA98km3UPn7858Ovp3BCb++Gkrwq2j9zhbtJ38EZDn3HQIU7Ki8esvl6XKbCiXr
	 zMc0smfeV6uc2HJw7pbr4tdSQI+iHahNsNVf74oyz2eIp/DGpp14GUbwO3pmycsYX7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796195019;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=AYLDQ+yf8AHdWNChzIaxivscwK5yCyOEEBVUQLHdUIE=;
	b=mMQn908RhZcPO/pGiq/oGF8AlPk84YDX14QH5i44vu0/A524M9C3UeXeU9WbQveSzj5O
	 ghB6gzIqle6V7waj43RrDM7I6aqz9uIWkb+WTJUsrMNH1xUSQxfzz7tAhdgX/IxkglXz8
	 XEDm2ZHNIcCDwbRiBSxT4JzQBPUoGOD7rqp+B9NR/7OWvW7UD2excVhHrdiE2Jf2dYNUN
	 RnoSyQvOI+OJr8yZ2Vgu5mX7cn9t4O8OBSk9dJUnTwnNzk/nG80GONagU71y7vfNdDycK
	 NUKMl5b5inXz4YeEzUjnFXcvisqwY22VG8snAxgsAYZ8maIKvCTeIR9GXRTAUhUCJRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=DkmXwj1L;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B2C2606A325
	for <linux-perf-users@vger.kernel.org>; Wed,  2 Dec 2026 07:03:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B2C2606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=DkmXwj1L
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-385d8a00598so21923706eec.1
        for <linux-perf-users@vger.kernel.org>; Tue, 01 Dec 2026 23:03:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796195018; x=1796799818; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AYLDQ+yf8AHdWNChzIaxivscwK5yCyOEEBVUQLHdUIE=;
        b=DkmXwj1Lqh4DyqpidOTcuXdqiZhDDeinHtrq1Xyc/mnCHXbKztS503sN3M1Xh4jGhG
         wWNyJL20qhhDyEScjBAwBhX5KzWqr8KqHDEo2GeEJAtXc6TcoODErn/AtAVLzbJfEIMv
         Z2Upbbdmc1ToaEmigXnyZ/DSsxGFV+BZ/FW+otWoxvLW1pZDGNZakPVI9ApAukIrIXgo
         /tpjvJkZ3XilP8yD+gx7cXYCP1PvddVz6HH0yFqBuPwgXceLJBpgzEP0EXtBS6QQzs5l
         nXNKIbq3ZtBGQv1TAvyUJe7v7klqPTX3ilfVmNGCtdourd+lMYi9pHRSm4dFOoTYK36Y
         Po4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796195018; x=1796799818;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AYLDQ+yf8AHdWNChzIaxivscwK5yCyOEEBVUQLHdUIE=;
        b=wDsGryYkYk4YtzV88aSOKnNDfZVFAV574Atzjf94ApOEO/Vl2nl9UQLZgGs8M9ivJo
         XBcLfiLf6MES8lWTF2Re+l3Hdm59AxkR9G845JyhjeMnq8CcrwYYuKUEDXJCDRn7j2SB
         1B+wGn20cFomeLVOiao+XpgYbuQPvK3z6vctnAetAM+TguJDipVABuTW0zeebaFzH9iw
         d8XWSyVFk+gE0FzmkZC1Dwaoe6+KI/WxADOfCzv3Vf6mn8SGMy3SYrWoet2NKaZefR67
         lZOvGpefmA07burVTNfq9XUZq4I8XFk42AZDq1mX2IlMEbYwEclX/SxYvrujYZTDgj5Y
         3GdA==
X-Forwarded-Encrypted: i=1; AL+hErGR1rfWyRDfK8rT+572EqP8GgR+JAykMyyWt7+nvjbED5km6OgS+Zt5LLRQRnneVTF0NEFXB7TviS9hDIlb8AdK@vger.kernel.org
X-Gm-Message-State: APuU4Z8PbDR5wsUQZ8JibQ3hdjHt49m+/LiPT2+9uU7VP40IhCYHhmG4
	+s45KFLaeeEc5hqkWj/AjPYDdISguXeF8sp4nbU5xNGRTiiBW9lOMqaXuwnSfnK4f6s=
X-Gm-Gg: AZFdTZfSZgE1Jk+hGs9XrdX9Vr3WB21VMNp7b/y81gECIMlGEwA+rnvOmYJ/Isrodro
	m1v9OF7Big6TvHQGiUr4zQigoq/PXYuR2bZpzlu4xtb2Yqha0wo7HE3PUPQBM8rZoZvu8IZNm26
	8HVhSWDvAWKBR69+TlvM9V68HSAe7V2RfsiIUCauJvuVxSEqqE91qxjcVLwadRRdle7pfGcZS0x
	4MyeHAGCiXrDnjjBglUZQMJK9Ca0xQoZnR2p89w4vyGWZdEMjG1N9nsMsp+5wOEhh6TgWjEVxBn
	cVSxKXsEiVmGLxN6YOoFv+wwnj0ALxLBLI3S7v1WZwX+1b/TmxH6+v6saTrSROZpPVF24uChqUW
	6G2IhglBM2/NZvJowlpSFJanrhPxQPT7rSnQazy5ywjFGkdeM88cjm9WYVVj8IC4UZKlLyYftPx
	e6KBFl51te/h0LK2rOcDPMFiEqMcxRK+Al/SltFtqBh8I7l3K5wbsiIqMLAli1jU9lYQaFG2XEZ
	VFHyiOqA0f/0lov5NTMVxQQv+pEgn0cajIs1fLU5H+CJY9kuSbWCyoRpfn56lKL9Tsh+Bf5cJIb
	4cAhrNygQojklYOTJ1qaci5gptWSLwjzVEfs9JqkSfR+AY5KnLRBBa91GWm2k8LFiJJM/Upo73v
	e5KgQ/MUByPc48U3KZNgQbL0YBzE=
X-Received: by 2002:a05:7301:6405:b0:36e:aa5c:7851 with SMTP id 5a478bee46e88-38570355b25mr41258847eec.27.1796195017938;
        Tue, 01 Dec 2026 23:03:37 -0800 (PST)
Received: from FJ7FR2JRQ3.bytedance.net ([122.224.103.72])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566fdce48sm122961153eec.14.2026.12.01.23.03.15
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 01 Dec 2026 23:03:37 -0800 (PST)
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
Subject: [PATCH v14 08/10] MAINTAINERS: add RISC-V SSE maintainers and file coverage
Date: Wed,  2 Dec 2026 15:00:12 +0800
Message-ID: <20261202070003.42491-20-zhangzhanpeng.jasper@bytedance.com>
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

List Zhanpeng Zhang, Himanshu Chauhan and Clément Léger as co-maintainers
for RISC-V Supervisor Software Events, with Yunhui Cui as reviewer.
Cover the architecture entry, firmware driver, PMU documentation and
selftests in a separate patch, as requested by Himanshu. Also add
coverage for RISC-V firmware drivers and the architecture selftests.

Link: https://lore.kernel.org/r/as79MHtNYd-VbUug@hu-himchau-blr.qualcomm.com/
Signed-off-by: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
---
 MAINTAINERS | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 93abbb315065..c2d283895ef4 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -24060,6 +24060,7 @@ C:	irc://irc.libera.chat/riscv
 P:	Documentation/arch/riscv/patch-acceptance.rst
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/riscv/linux.git
 F:	arch/riscv/
+F:	tools/testing/selftests/riscv/
 N:	riscv
 K:	riscv
 
@@ -24072,6 +24073,13 @@ T:	git git://git.kernel.org/pub/scm/linux/kernel/git/iommu/linux.git
 F:	Documentation/devicetree/bindings/iommu/riscv,iommu.yaml
 F:	drivers/iommu/riscv/
 
+RISC-V FIRMWARE DRIVERS
+M:	Conor Dooley <conor@kernel.org>
+L:	linux-riscv@lists.infradead.org
+S:	Maintained
+T:	git git://git.kernel.org/pub/scm/linux/kernel/git/conor/linux.git
+F:	drivers/firmware/riscv/
+
 RISC-V MICROCHIP SUPPORT
 M:	Conor Dooley <conor.dooley@microchip.com>
 R:	Valentina Fernandez <valentina.fernandezalanis@microchip.com>
@@ -24128,6 +24136,7 @@ M:	Atish Patra <atish.patra@linux.dev>
 R:	Anup Patel <anup@brainfault.org>
 L:	linux-riscv@lists.infradead.org
 S:	Supported
+F:	Documentation/arch/riscv/pmu-sse.rst
 F:	drivers/perf/riscv_pmu.c
 F:	drivers/perf/riscv_pmu_legacy.c
 F:	drivers/perf/riscv_pmu_sbi.c
@@ -24176,6 +24185,20 @@ F:	arch/riscv/boot/dts/spacemit/
 N:	spacemit
 K:	spacemit
 
+RISC-V SUPERVISOR SOFTWARE EVENTS
+M:	Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
+M:	Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>
+M:	Clément Léger <clement.leger@linux.dev>
+R:	Yunhui Cui <cuiyunhui@bytedance.com>
+L:	linux-riscv@lists.infradead.org
+S:	Maintained
+F:	arch/riscv/include/asm/sse.h
+F:	arch/riscv/kernel/sbi_sse.c
+F:	arch/riscv/kernel/sbi_sse_entry.S
+F:	drivers/firmware/riscv/riscv_sbi_sse.c
+F:	include/linux/riscv_sbi_sse.h
+F:	tools/testing/selftests/riscv/sse/
+
 RISC-V TENSTORRENT SoC SUPPORT
 M:	Drew Fustini <fustini@kernel.org>
 M:	Joel Stanley <jms@oss.tenstorrent.com>
-- 
2.50.1 (Apple Git-155)

