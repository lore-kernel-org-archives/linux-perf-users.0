Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797734810;
	b=joggNgujt91ooKhU8UzAhitMpDiorFTgdO0XzNU6oK6hyjs8B3dibFZVBElrVAYVetj1
	 cZhDaOuvZZODKbbYhVpQh5nfQTQJiqYjgkpN8zykCsSLx9KMwAMpf45LqUJ04omiqD6px
	 D9Q9nu0kBFAp/MUq3IK3oetcgnM3BYUoNzW0ZwaqLtxqzAEdA/BEaXP96pNDJMjKhCQm9
	 z0WTgAHn+qw+Kmg6lpCdaE4wazXxIP0lL6scsOximeIFg6C3tIdHUhSLjhTZ7HfGRtdjc
	 CZV7j3Frsz6NemruUgx/6EPXIL0b54WG+ehjPBuduqyT0bDwZ8Oz2f8DgUztuNx3Y7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797734810;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=aYA0eNcFCjumIu6mRibaNfyfRceXh4RbHnTX4ReumoI=;
	b=TVf8PlgSefv5+YIa3MrRNy9qTEPr/ahDK7KFKkmtknQYVmGXcypwDiDT47iAcCWE0kMa
	 ysRTQiiMxzOGodhvOn0MBH8f6V7vRV2cI9WV+ZigvgpNGv07EAWDJqbjEUSFOGa8CVTsT
	 o1BkzLYNnw/dDrCAtZSBr3I77/7o2o8Lio3IZ2JlxuKPFi/xSJjix5zDZgMUTpDOzIM3B
	 +Vum+rgMLNwvg+boQB0wkJLATYsJETC/F26AXf1dqFPyh/LqXmlNyvFIOFmZ7IwSNiss5
	 RQcGesXPxLbLA+Yn0s8itlkTZoyqYb9aytu8syZ0VzYw32LeGBuJ2Eq/tDV6/HX2Qww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VvmrpmBO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91479606A337;
	Sun, 20 Dec 2026 02:46:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VvmrpmBO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1CC6A1F000DE;
	Sun, 20 Dec 2026 02:46:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797734810;
	bh=aYA0eNcFCjumIu6mRibaNfyfRceXh4RbHnTX4ReumoI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VvmrpmBOlNHUFa8Gr5Lh3JK4p7T3C2+Xn3t1vuvCPlwyLImHj8VVCP1WJ7h3SQBP5
	 yKEQm1QlW67jZ7u2vZUO/uoSHjRejtQJpom2gxH8akvacce/f4Umwcg2iHg4Qsl9ka
	 O0LdnEDZEjtScYPkBvduCOLwksXy6pbv+GarGUtXYkE/UYSOkRKkZcO2wye/GvyEwB
	 ZUIghulnADNfcw335WJwoZ11+n/VJiha4C4F7XPu2J3J8ibwsplwuGtBTlM9VN5FQJ
	 jd9pWGKRK5eCO9CRCK1uQwdKr7ZXompF5afZDtsBlEBZfvUfnlDnk+1AhvnQ1G69xw
	 p6LczFrYC6/xg==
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
Subject: [PATCH v5 3/9] kbuild: factor the userspace ABI flags out into KBUILD_USERABI
Date: Sat, 19 Dec 2026 21:46:34 -0500
Message-ID: <20261220024640.1480089-4-sashal@kernel.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

KBUILD_USERCFLAGS and KBUILD_USERLDFLAGS pick up the flags that select
the target ABI for userspace programs: --target= under clang, -m32/-m64,
or CONFIG_ARCH_USERFLAGS. Collect those in KBUILD_USERABI and export it,
so programs built outside of kbuild's userprogs can be compiled for the
same ABI without also inheriting kbuild's warning and language flags.

No functional change: KBUILD_USERCFLAGS and KBUILD_USERLDFLAGS keep the
same value.

Signed-off-by: Sasha Levin <sashal@kernel.org>
Reviewed-by: Thomas Weißschuh <linux@weissschuh.net>
---
 Makefile | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/Makefile b/Makefile
index f12dc7a087f59..3b274340fa011 100644
--- a/Makefile
+++ b/Makefile
@@ -657,7 +657,7 @@ export CPP AR NM STRIP OBJCOPY OBJDUMP READELF PAHOLE RESOLVE_BTFIDS LEX YACC AW
 export PERL PYTHON3 CHECK CHECKFLAGS MAKE UTS_MACHINE HOSTCXX
 export KGZIP KPGZIP KBZIP2 KLZOP LZMA LZ4 XZ ZSTD TAR
 export KBUILD_HOSTCXXFLAGS KBUILD_HOSTLDFLAGS KBUILD_HOSTLDLIBS KBUILD_PROCMACROLDFLAGS LDFLAGS_MODULE
-export KBUILD_USERCFLAGS KBUILD_USERLDFLAGS
+export KBUILD_USERCFLAGS KBUILD_USERLDFLAGS KBUILD_USERABI
 
 export KBUILD_CPPFLAGS NOSTDINC_FLAGS LINUXINCLUDE OBJCOPYFLAGS KBUILD_LDFLAGS
 export KBUILD_CFLAGS CFLAGS_KERNEL CFLAGS_MODULE
@@ -1262,15 +1262,17 @@ endif
 USERFLAGS_FROM_KERNEL := --target=%
 
 ifdef CONFIG_ARCH_USERFLAGS
-KBUILD_USERCFLAGS += $(CONFIG_ARCH_USERFLAGS)
-KBUILD_USERLDFLAGS += $(CONFIG_ARCH_USERFLAGS)
+KBUILD_USERABI := $(CONFIG_ARCH_USERFLAGS)
 else
+KBUILD_USERABI :=
 # If not overridden also inherit the bit size
 USERFLAGS_FROM_KERNEL += -m32 -m64
 endif
 
-KBUILD_USERCFLAGS  += $(filter $(USERFLAGS_FROM_KERNEL), $(KBUILD_CPPFLAGS) $(KBUILD_CFLAGS))
-KBUILD_USERLDFLAGS += $(filter $(USERFLAGS_FROM_KERNEL), $(KBUILD_CPPFLAGS) $(KBUILD_CFLAGS))
+KBUILD_USERABI += $(filter $(USERFLAGS_FROM_KERNEL), $(KBUILD_CPPFLAGS) $(KBUILD_CFLAGS))
+
+KBUILD_USERCFLAGS  += $(KBUILD_USERABI)
+KBUILD_USERLDFLAGS += $(KBUILD_USERABI)
 
 # userspace programs are linked via the compiler, use the correct linker
 ifdef CONFIG_CC_IS_CLANG
-- 
2.53.0

