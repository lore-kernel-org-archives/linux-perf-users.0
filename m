Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797291441;
	b=bTRmku+SDiF/UJ1CEdDwYz75Q0HU881xsyVg3WGujJnUnpnsEDSdr5HqglLBA/fiWnB+
	 ngp1RsSxENdGv4FSfTlFvpUyj6DAgYyeMaCf2ytGMIv7U1gynj67V9QGNtLCt9FMsAc3R
	 vURgVgAidZZ9jJdecy7I34g1rizcAp9jBKKtDzngWdhq9z/8uX0Nn9O3KArxtzCa2AeVW
	 /ig/URfAlCxF1mubmOsC2kWT+kvgOtye/zY/CjvNpbWdBES7DRx/DDuiHM5XAswT+rq4o
	 Lfz+WuOxh5kPS7fm5O9wHRBI/PGZ4JAx8ZnaA+z0DSqrgEVU4llE7/NnkUSozaoFonA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291441;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=132JN1FYOoJoxK0jQ0M2xLJBO66OLX50aDEw9OReIh4=;
	b=5MdcOidbv8HgYP18foq2PaRHz3hfCIeHYbr3U+BfNRcPi7a6Y0BKPNoGr8zZVwnFfbPd
	 eo6Jo/dqsSqOOC9I3m1bFQ47uVojbasVBzZbYbuDWc8eVRTD925Yh5ztwKITur2x7yX6c
	 CTCHepy6oRkj3s4WG/73VpJG+TLKvKA+fT1gpzSPL/snqI2l0I7uyxt8M/qzJA+PAUj4c
	 irux53M1B8ivVHdys/w7TCIdunF3dXzcBlbIud5M9+VMnQCAWKr5szlovqUKHMsNO4S3r
	 Gs7W7SGsLX3Qj5d99v1j3bYiZDcufZ4UtxTZZxi5LPnSKBq4aZpIH2hBbwIwoxyGPHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DV7OjZ2X;
	arc=none smtp.remote-ip=74.125.82.69
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B494660A2635
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 23:37:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B494660A2635
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DV7OjZ2X
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b56c696405so415101c88.1
        for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 15:37:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797291440; x=1797896240; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=132JN1FYOoJoxK0jQ0M2xLJBO66OLX50aDEw9OReIh4=;
        b=DV7OjZ2X13t92K1yqEdTNEvt589lk6oEZNdbu1cjPOIX0yjEwH9q494VQGgkgWCcjh
         zEiMBqaOwu3ipircdttQRyXVTz4LEOVJNhZxKskLjjem0Em4U/TP4PKS/hvJiObINiZ2
         Fh3dkHygp5JlVKCSqGDl4P0c5H57/EJSqup+ky5VY79q76CEqpntJFdffm0vO+mHQ8om
         5pPxUyIOHlbOrmQkJb7xyg1sMZ1VvTc3JCTmVhDm0rAF3fWAM66WmJv7KolvzePepa1q
         vzy+2FT84kcuwNMtNLuwd2XLU1JtFr4qo68NRqUGIlZI5rCHFNCcTuqD7PnfloP/AWKd
         Vsig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797291440; x=1797896240;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=132JN1FYOoJoxK0jQ0M2xLJBO66OLX50aDEw9OReIh4=;
        b=qFXHc/lVdOir3AIWTfUycd7S/I0x9B8Zf9oENrpWGnGsyBrzGvYa8bcM4STOhr64wQ
         NdqKg6oWmUwlHjzIovWkCA8SySlGI2Wb58mVVzCNYh4ws4KkSNTze5Fjd7idyddaXRoM
         RQFZZ1Cn9CFt9A4oO6d05i0w4v+Ycbza80Yvg9Y+7f4dmm3wYUBYUstIUQzewZOM7Xw/
         9IrbyHxKlSOtlzULTJyWkIkHw4k+q+YUK6+jHhQ+ycJHoR8+bbkkiEk44sD1GOkrmgEn
         WGmooWYwLz5Yl64YlMfq9Om+tQGOb/mWtXpbphrFEbbgl+tR6F3+4GYQwVnjAyiIETQq
         cebw==
X-Forwarded-Encrypted: i=1; AL+hErG6W5ciOQdDopwpYiBh7j7dTrhiYH0vNtxuO6nBM/xoY5MOszndal5yOK7224ghBKzgxb58BDyWU3SiSl/dCWsq@vger.kernel.org
X-Gm-Message-State: APuU4Z/I6ouNgI7X+Hl0FICfAufIAB+pRfLEQS7kg9+r8FxbCLTGKB9S
	eI5gsPcld3Vte2tSB4HMailCX8HOIwTIHl6s4Xt9qpi+cEPT3/i8eovTBLfy+NU2WlHPrknNeAH
	8fsqlv7b5sg==
X-Received: from dlbbo35.prod.google.com ([2002:a05:7022:43a3:b0:1b5:b49b:ce13])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701a:8148:20b0:1b2:559b:67ed
 with SMTP id a92af1059eb24-1b783c1f6a3mr151441c88.26.1797291439444; Mon, 14
 Dec 2026 15:37:19 -0800 (PST)
Date: Mon, 14 Dec 2026 15:36:28 -0800
In-Reply-To: <20261214233628.2800829-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214233628.2800829-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214233628.2800829-16-irogers@google.com>
Subject: [RFC PATCH v4 15/15] MAINTAINERS: Add Minimal DWARF CFI stack
 unwinding entry
From: Ian Rogers <irogers@google.com>
To: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	jremus@linux.ibm.com, acme@kernel.org, namhyung@kernel.org, 
	dylanbhatch@google.com
Cc: jpoimboe@kernel.org, rostedt@goodmis.org, peterz@infradead.org, 
	mingo@redhat.com, tglx@kernel.org, bp@alien8.de, dave.hansen@linux.intel.com, 
	x86@kernel.org, hpa@zytor.com, catalin.marinas@arm.com, will@kernel.org, 
	mark.rutland@arm.com, linux-arm-kernel@lists.infradead.org, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	linux-riscv@lists.infradead.org, hca@linux.ibm.com, gor@linux.ibm.com, 
	agordeev@linux.ibm.com, borntraeger@linux.ibm.com, svens@linux.ibm.com, 
	linux-s390@vger.kernel.org, arnd@arndb.de, linux-arch@vger.kernel.org, 
	shuah@kernel.org, linux-kselftest@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, wnliu@google.com, 
	Ian Rogers <irogers@google.com>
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
2.56.1.987.g2ec0ab4260-goog

