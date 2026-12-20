Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797734805;
	b=d/gIFCZHWb+Lzi5gxAlLPYSxl5yaXYLzlEqgZI/c7aZeqzWtpFbHrPu9lTRIUvn14gso
	 XVBC0n3gSJQ6osDTslGqte8ClYrpqr+1GvUKbyOdLT8WlyjGjKZ/0hsJELyOrKuGX8Uda
	 GmFYIpgnGZrWMwV2A5nNQnxz8dGiCRe10Odh2bX6wFyswej8xvQSsVQUtjtUiSd1Osrr8
	 jFFZ20Bcxu9AaPBUjd4aTKHwVQ4FgQ1oAuj9esZbMhqVXYCl43tSfSYppTTsX4wBJZb3A
	 rE+03QbcRWBqvq8Hd0sLarSqz2xr1BiFmeTQIPwh/+da9UUIk01byfpJ0dIcbZQNGuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797734805;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=e7D+JlaBrotY4W9NOZPKfdsM0K9DMWFzYsx3ypOu4Wk=;
	b=nzjzyKfK+X6+zu6DQyYC7FcLubTuA08CwOQeCdqcKc2vTc+boFB6yI2gMV8viKlEzkaO
	 yzX6jE0WSP1w/WADpmCtrp1B5PIsrl674bIJW9OcXSrnzrIHbyw27sz9KMOrPzoOZU3A1
	 8r4gBV5xmrKPVhD7P55rHqyRDNm1f66H/92TPp6PDc2bI/kcNUXKSXUUKspN33Voq913V
	 Vji+HbPQa35OwMwvaseEQMTnFDyIQg7wri324uXhWWell1AWwzyPUx4n+zdQqg1meDqhl
	 bZGswpvBqFE7K1WtsThM9SojSCGOc/NxH2bKYGqLdz8pAPcC+9WUUXf9UMw6eIWCBYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g2I1+yj+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB6CD606A681;
	Sun, 20 Dec 2026 02:46:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g2I1+yj+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A88741F000DC;
	Sun, 20 Dec 2026 02:46:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797734805;
	bh=e7D+JlaBrotY4W9NOZPKfdsM0K9DMWFzYsx3ypOu4Wk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=g2I1+yj+CGSyUf0/mHM0IayWf09wl2rWjLV2cOQ5M67OHoQOW2KD1aLVK7YRYYpZd
	 Qza56Anq9PkLsBgp00c6w3x7E0dF9ztiwiasZEu2pboT7JPbN+/1kyyENRb8Z+hzjQ
	 eL1Zine+4Su4KyJCRGyzvgoXG67Fy9BHIu7v/YdeIG/sU0Cyir9NqlxS74n1JroNFx
	 tQznAFHQFQmiXOkxUkh5+mKXks/fDDs3zoDWr6E93vEnyuSYjJxTJItAsPO7f42nar
	 lHLbsl7ZQzqtJJ2nnkkvRGkjC1klB6OMB/p2R0REzN4cbK1Dybc6iifyIZO4xbL543
	 XJyMfg3MvjoaA==
From: Sasha Levin <sashal@kernel.org>
To: Nathan Chancellor <nathan@kernel.org>,
	Nicolas Schier <nsc@kernel.org>,
	linux-kbuild@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	linux-perf-users@vger.kernel.org,
	=?UTF-8?q?Thomas=20Wei=C3=9Fschuh?= <linux@weissschuh.net>,
	Andrew Morton <akpm@linux-foundation.org>,
	Thorsten Leemhuis <linux@leemhuis.info>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v5 1/9] selftests: lib.mk: define LINK.c, COMPILE.S and LINK.S when make has none
Date: Sat, 19 Dec 2026 21:46:32 -0500
Message-ID: <20261220024640.1480089-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261220024640.1480089-1-sashal@kernel.org>
References: <20261220024640.1480089-1-sashal@kernel.org>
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

The kernel build runs make with -rR, which removes make's built-in rules
and variables. tools/testing/selftests/Makefile copes by clearing
MAKEFLAGS for its sub-makes, and lib.mk defines LINK.c, COMPILE.S and
LINK.S again, but only when building_out_of_srctree is set. A selftest
directory built directly by a make that inherited -R gets neither, so
LINK.c is empty and the generic rule tries to execute the source file:

  make[4]: acct_syscall.c: No such file or directory

Define them whenever make does not provide them, as make itself defines
them, so that they are the same with and without -R. The definitions
lib.mk used for O= builds until now differed from make's only in using
TARGET_ARCH instead of TARGET_MACH for assembly, which no selftest sets.

Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 tools/testing/selftests/lib.mk | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/tools/testing/selftests/lib.mk b/tools/testing/selftests/lib.mk
index 506cb26510e4d..ddcd0b65dfb0b 100644
--- a/tools/testing/selftests/lib.mk
+++ b/tools/testing/selftests/lib.mk
@@ -212,14 +212,11 @@ CFLAGS += -I${top_srcdir}/tools/testing/selftests
 CFLAGS += $(USERCFLAGS)
 LDFLAGS += $(USERLDFLAGS)
 
-# When make O= with kselftest target from main level
-# the following aren't defined.
-#
-ifdef building_out_of_srctree
-LINK.c = $(CC) $(CFLAGS) $(CPPFLAGS) $(LDFLAGS) $(TARGET_ARCH)
-COMPILE.S = $(CC) $(ASFLAGS) $(CPPFLAGS) $(TARGET_ARCH) -c
-LINK.S = $(CC) $(ASFLAGS) $(CPPFLAGS) $(LDFLAGS) $(TARGET_ARCH)
-endif
+# Make's built-in variables are not defined when run with -R, which kbuild
+# passes down when a test is built from the main level.
+LINK.c ?= $(CC) $(CFLAGS) $(CPPFLAGS) $(LDFLAGS) $(TARGET_ARCH)
+COMPILE.S ?= $(CC) $(ASFLAGS) $(CPPFLAGS) $(TARGET_MACH) -c
+LINK.S ?= $(CC) $(ASFLAGS) $(CPPFLAGS) $(LDFLAGS) $(TARGET_MACH)
 
 # Selftest makefiles can override those targets by setting
 # OVERRIDE_TARGETS = 1.
-- 
2.53.0

