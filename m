Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796678819;
	b=Z53+boNd6gIMSkmbIwydj6EyesqyADdN2tJTI3Tthub1Tw+rsSXeaRij66J5GvZwrUyS
	 lPrK7KIRMk3oW0UK8Bgg/EWmy+2IeS6ZxzQi3FUz+6S2hTcnIYgbr/mAi0CyivukC6sr1
	 nsILpmqu7eB2/4yglKUpKgqOxjk8/Z1SCDO15r8IArRn+E0BMJMGdmeSSMiwEIFzi1m+Z
	 9eslDVlvhRs3MkDtdcyr0xwm2ZmG9mjT9jNIWxpyDzPYHRkJY8UPfICBMs9JWe4+POwkd
	 RprzwBycMXfy6YajQDFbbRLyX3TCrcN3OdERbzq6FhX9VrCiUmHMVWgxCjJvmIsMnuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796678819;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=VWazz0tGGXjarvba8sqkC02qPkhvWBQU7f8zXzcNn+g=;
	b=xsCte6pFM5kLO1zezGSxeEh8uR+MynvVMPINZxNHzAqiCh7pYMoxpNiMArogLt+5Rd5V
	 99cu7BeivH+J1HIWYAdQgPY/ikqLaCmrLabg8Cz6Phu377/WBtI3/RepJQXmLy0rs+kos
	 YsrDrgVb6Jo+2Ug1GqQV9NFVREs3CfyGBlfntuDJ1gwqOUIHfXTfMyCMSMB5Kyh4wUIXK
	 9QTKCQ27eTyiAclDwARuNTF+Sb5xdn4hIEzbf32/kytxUav3A7d3Mq9uSpnxQ0gE+g27Q
	 OL3iWTMgXTBP3Y2qvFJ1Wx6zxgSaAuB2pk8mMdMrQbj4L2X8tgOx1u+Iu8+uSEsvqiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Q8aqhiJM;
	arc=none smtp.remote-ip=74.125.82.72
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8D60606A6B5
	for <linux-perf-users@vger.kernel.org>; Mon,  7 Dec 2026 21:26:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8D60606A6B5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Q8aqhiJM
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b5d5f0e191so171160c88.0
        for <linux-perf-users@vger.kernel.org>; Mon, 07 Dec 2026 13:26:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796678818; x=1797283618; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VWazz0tGGXjarvba8sqkC02qPkhvWBQU7f8zXzcNn+g=;
        b=Q8aqhiJMmhDvsU9OGDtq+SxW9oY85ZxfshKqz7ESshUIjndW2a+Njkv+kmBfgAaMGL
         3rSrRQ5YqIGmqazMB6sL2fnwxgRhPbOCz2zkUqFc/dvSkUxSIt+jSpJVHn7g5xPCQ5GE
         7O6UrPO9kyO9SjGLMfVnt7r74MufMi+p9XaRUYFgqjR4Hs2jDvSYWtSt5DFY1iHUvs7e
         CXWfn0RQtkn+PaDU1cFWaNIjiTx1zIbijQ3t3v9KmQw85nSYgk9n8yibBZCDdhivLNjV
         8dbO9y2fCNXH1yR1XxjxVfIZMgtcAJOsP0GJVBR556JOLl4JORlx6TwK1AVOUm+3nBSU
         3TSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796678818; x=1797283618;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VWazz0tGGXjarvba8sqkC02qPkhvWBQU7f8zXzcNn+g=;
        b=JTra3tFApJPX4SUhg9lQYmlvvNJMOYshlQubKD4TLSp4sZ8LLDvwccl/+AoKmoP9Pd
         He+7lwDmep5QPPw5zCYw1MamlrfQucWki59vph4K/RSD9kXCBB8lW+3mlkixJM1K7u/d
         6EvNkpqFAvWcFIXzvDoire92HqA5kemBhetmnG6dpAcGEeTmMshKNT23IKjBsHMIz3rK
         gr+VLkA3dDROqS5XSLXgvbsCk3DTtckLGDhEDB9MuFdR6TdrDyvJoKnXcKYGKBiAJ4Fu
         fM3o/zT0V4tVwcEgC9w80TM+b3gaXC/lwabCOh0tHNMSZ2XHE0EiENfk1WlI8XnWz93j
         8+fQ==
X-Forwarded-Encrypted: i=1; AL+hErHfGHwuAOqWZ29jU/pcOGxh2R/+Baig3zr0D3GJLO2WfPwmXivJn37DFw0Ri8ESUD18LlMneWnNTgH0+Ez4p4Cr@vger.kernel.org
X-Gm-Message-State: APuU4Z9e1ypq1H5Rp1moL/iwzaKwa1/XhG1wAy4daFnHFwI2syN9tswE
	dYycKoLQMgqzgT3U2LlqXN26uRtaEuBIm8G26HE3hekqqESUqjguGss0IGlr9X4q4L7aPUf7nOU
	nf21RPx36WA==
X-Received: from dlgj7-n2.prod.google.com ([2002:a05:7023:e47:20b0:1b5:b49b:ce13])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7022:438d:b0:1b5:c1c7:6a48
 with SMTP id a92af1059eb24-1b5d72399b2mr18509327c88.26.1796678817601; Mon, 07
 Dec 2026 13:26:57 -0800 (PST)
Date: Mon,  7 Dec 2026 13:26:25 -0800
In-Reply-To: <20261207212625.1532012-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261207212625.1532012-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261207212625.1532012-9-irogers@google.com>
Subject: [RFC PATCH v3 8/8] MAINTAINERS: Add Minimal DWARF CFI stack unwinding entry
From: Ian Rogers <irogers@google.com>
To: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org
Cc: jpoimboe@kernel.org, rostedt@goodmis.org, peterz@infradead.org, 
	mingo@redhat.com, tglx@kernel.org, bp@alien8.de, dave.hansen@linux.intel.com, 
	x86@kernel.org, hpa@zytor.com, catalin.marinas@arm.com, will@kernel.org, 
	mark.rutland@arm.com, linux-arm-kernel@lists.infradead.org, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	linux-riscv@lists.infradead.org, shuah@kernel.org, 
	linux-kselftest@vger.kernel.org, acme@kernel.org, namhyung@kernel.org, 
	linux-perf-users@vger.kernel.org, jremus@linux.ibm.com, 
	indu.bhagat@oracle.com, wnliu@google.com, dylanbhatch@google.com, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Add a MAINTAINERS entry for Minimal DWARF CFI stack unwinding covering
the core .eh_frame / .eh_frame_hdr bytecode interpreter and KUnit tests,
the user-space PT_GNU_EH_FRAME VMA unwinder, and the deferred user-space
CFI kselftest.

Also add arch/*/include/asm/unwind_user*.h to USERSPACE STACK UNWINDING
so architectural unwind_user headers on x86, arm64, riscv, and future
ports are routed to the user-space unwinding maintainers.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 MAINTAINERS | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 2f49dfb82fa2..d127c53343fc 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -9497,6 +9497,16 @@ Q:	http://patchwork.linuxtv.org/project/linux-media/list/
 F:	drivers/media/usb/dvb-usb-v2/dvb_usb*
 F:	drivers/media/usb/dvb-usb-v2/usb_urb.c
 
+DWARF CFI STACK UNWINDING
+M:	Ian Rogers <irogers@google.com>
+L:	linux-trace-kernel@vger.kernel.org
+L:	linux-kernel@vger.kernel.org
+S:	Maintained
+F:	include/linux/unwind_dwarf_cfi.h
+F:	kernel/unwind/dwarf_cfi*.c
+F:	kernel/unwind/user_cfi.c
+F:	tools/testing/selftests/perf_events/unwind_user_cfi.c
+
 DYNAMIC DEBUG
 M:	Jason Baron <jbaron@akamai.com>
 M:	Jim Cromie <jim.cromie@gmail.com>
@@ -29285,6 +29295,7 @@ USERSPACE STACK UNWINDING
 M:	Josh Poimboeuf <jpoimboe@kernel.org>
 M:	Steven Rostedt <rostedt@goodmis.org>
 S:	Maintained
+F:	arch/*/include/asm/unwind_user*.h
 F:	include/linux/unwind*.h
 F:	kernel/unwind/
 
-- 
2.56.1.987.g2ec0ab4260-goog

