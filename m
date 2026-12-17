Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797486461;
	b=Hga5SQziRiRXxPedIMKEfCNcy1l+uG57qUgO6Trb4St4+PRpkxz3U6RJ0MRlLHPPVAZ4
	 +U+SsMJB6WJj75YM2D7xzpEuhdWks0lhxpvbJLNuRz9fIGN7WFQt7/A1uQ4nOAIdwj5bx
	 xyDUjhWTxp1BXY7BaVvCjZ3yrhWAvJJqB9Tf5SzXJhttk67AShm+WBYcIhP7FCh67V4et
	 DNhjJqPXHkkNXQtcZHmJTGuQUD5fKqMdCVi8aMVT/NKfMbJrXI3/w6yUF0+i2K+vpqgk6
	 7k9wyPjN9VNK16qpVMEPpzF4oBBeXHEx9zLu2607JHJcAvonmLWFnkUCpq3TFRp5gJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797486461;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=gBttM/fW1SC/E1UM6WGadSQPq9rh6JBQHXUvJL80hUA=;
	b=FKmKlwJmfA7ExUd4hUPu6pZfx43S/8CR5JhbJyLjxyK96NhudmjGmDtSb2Z2U3CmkTxr
	 DQ43FlwgMSWhztra6waQ7iYpH7H0CKQ1+GaG+TeKq8ZD3vALDE/LkSsYeq0c+bkAOrtNM
	 412t2oeVwraliUHGcWW8cKEP/n5cw4u72JB0S0bstRYyw0qAQArO5tlLZ66En+a0sFlrU
	 CEFN2JX+9uir6k0xJUwV1LePN+4fo3y6k/m6ZpNBbDAInhbMtLYDTpUC624FGRQa9bIUq
	 Y2frdyMP17vNceYQk4DUlwQhtatZLahSjPuk9T4LMiwdXkMKEPmcGABwBFu3QAHE4ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TL0kfXHB;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F535606A33D
	for <linux-perf-users@vger.kernel.org>; Thu, 17 Dec 2026 05:47:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F535606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TL0kfXHB
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-3869accaac2so210976eec.1
        for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 21:47:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797486460; x=1798091260; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gBttM/fW1SC/E1UM6WGadSQPq9rh6JBQHXUvJL80hUA=;
        b=TL0kfXHBl+2Vbg+EXGhVAg3Su/DPwPjm1Llda6DfTpULCRxGfpqcWYjMF6TwmYTj2q
         IOmmP+33j1xltbj/b9kSfh+sloUrWvaRQb4WFC7wafOVWeotBphNT39bAmOL+fuZJjuf
         qhy9j/vSaXGma+63VegWceIqK+VSpRwcqqQIoh7xt0B1nGWFa5fDyYAl8SWM4yFly4fy
         K/adlZupS2ntNDCq2IWBsPwTzeleonIEk+AtVv58gxjAJmA6Ds6QIJb3Sz+GNQ/4ME69
         N8KsSLQQ8go2fZ3qbMhAwv3MqbAmxenSZOPjhh1TDH1uz4Btecv5Nj4dIxQARgnN04Is
         Esdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797486460; x=1798091260;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gBttM/fW1SC/E1UM6WGadSQPq9rh6JBQHXUvJL80hUA=;
        b=AbUKaIgKR1/Y7WDGSGkhDAgsAJJwk0Yys4dZHNM1kVJp4RyhwT6GLk4aG+PZ4AXRPS
         nUrpXhJ4N1yKxcdN1ezrFtJoTH9hxphWpzPmO2HOBjWAD26jHpVO0sddtreXzhQu05Di
         3sEeiQNAqJtTCSyt1hVI7J5WV8F+8KT43PktVrxtgVPR9JuncXFGoDgXDB5SFCd6rHUU
         CDRWk6d6brJM4scEuXj5p7JTgUz/i/TNlxkwyNzuLCJ6Lyarq+UvPv6uVC0N6RagDhS2
         o8/PKfecGotJtu13HDaF+rk5auJs/Hvxi0r/+HfkMSnEeQjNaCdb0m+L74mxBiz/jTXb
         49AA==
X-Forwarded-Encrypted: i=1; AL+hErF0yQ4RYQaOrUwflIqjA0AeoZcDdjpBb/QxucrG4g00/gtZnA4AThoi5NxlW+wBPXHSxN3zKhdYtue/eK5p8zql@vger.kernel.org
X-Gm-Message-State: AB4q+uEjmxcpLIE1QCM6thjjhgOZgD+7Ea1gnGS+37irmR1gRZNZL4wC
	SsnybIocPCS1aX/X2e2w6rTKxm24oXaDh4UIXBEzdWpk4A/b06i1TSX0jBVx+KWlS5xPEv5Rmda
	YBBa5h+qPbw==
X-Received: from dyckg3.prod.google.com ([2002:a05:7301:d183:b0:386:c6ca:4211])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:188b:b0:385:5ea7:73f
 with SMTP id 5a478bee46e88-38a725d1fffmr991223eec.7.1797486459989; Wed, 16
 Dec 2026 21:47:39 -0800 (PST)
Date: Wed, 16 Dec 2026 21:46:30 -0800
In-Reply-To: <20261217054630.1711222-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261217054630.1711222-1-irogers@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261217054630.1711222-16-irogers@google.com>
Subject: [RFC PATCH v6 15/15] MAINTAINERS: Add Minimal DWARF CFI stack
 unwinding entry
From: Ian Rogers <irogers@google.com>
To: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	jremus@linux.ibm.com, rostedt@goodmis.org
Cc: jpoimboe@kernel.org, peterz@infradead.org, mingo@redhat.com, 
	tglx@kernel.org, bp@alien8.de, dave.hansen@linux.intel.com, x86@kernel.org, 
	hpa@zytor.com, catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com, 
	linux-arm-kernel@lists.infradead.org, pjw@kernel.org, palmer@dabbelt.com, 
	aou@eecs.berkeley.edu, alex@ghiti.fr, linux-riscv@lists.infradead.org, 
	hca@linux.ibm.com, gor@linux.ibm.com, agordeev@linux.ibm.com, 
	borntraeger@linux.ibm.com, svens@linux.ibm.com, linux-s390@vger.kernel.org, 
	luis.augenstein@tngtech.com, maximilian.huber@tngtech.com, 
	gregkh@linuxfoundation.org, arnd@arndb.de, linux-arch@vger.kernel.org, 
	shuah@kernel.org, linux-kselftest@vger.kernel.org, acme@kernel.org, 
	namhyung@kernel.org, linux-perf-users@vger.kernel.org, wnliu@google.com, 
	dylanbhatch@google.com, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Add a MAINTAINERS entry for Minimal DWARF CFI stack unwinding covering
the core .eh_frame / .eh_frame_hdr bytecode interpreter and KUnit tests,
the user-space PT_GNU_EH_FRAME VMA unwinder, and the deferred user-space
CFI kselftest.

Also add arch/*/include/asm/unwind_user*.h to USERSPACE STACK UNWINDING
so architectural unwind_user headers on x86, arm64, riscv, s390, and
future ports are routed to the user-space unwinding maintainers.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 MAINTAINERS | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index aa5ea0090cb6..efab106fe510 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -9487,6 +9487,16 @@ Q:	http://patchwork.linuxtv.org/project/linux-media/list/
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
@@ -29280,6 +29290,7 @@ USERSPACE STACK UNWINDING
 M:	Josh Poimboeuf <jpoimboe@kernel.org>
 M:	Steven Rostedt <rostedt@goodmis.org>
 S:	Maintained
+F:	arch/*/include/asm/unwind_user*.h
 F:	include/asm-generic/unwind_user*.h
 F:	include/linux/unwind*.h
 F:	kernel/unwind/
-- 
2.98.0.rc1.299.g237ac43ce3-goog

