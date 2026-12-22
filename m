Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797972132;
	b=enWR4OSrGn5SoSQG12frtd5AKn0JyxMLGU0Hij1pBrk3r+oc2XNk+xtPEEBNXSp2RLTZ
	 Z4GjlC7xZmFikplH+WMkax28F6HJiGA3NAADPSKlyT57Yx/RJ3D2ZdzTfpZZuY4ySRaiZ
	 NoLsyUkR7BzHxkVFVxbf6SNoNPioJy/DrwyM2BtOsgOyAo2frydz9K7fx1U0WRXsF3JV2
	 h2j6OgbErShxQYsv20i/A7jBTU1ieMPBICWcj+YDwmVK5lqH4HmJPGR00AbX//t4+8J7C
	 uGdhO8YHfLMMOAbqWY4RydpBVq2X+KLYlwmw1VGZok3aR9MFKpgaQHppm7l/U/C0/sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797972132;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=sz+sQQgo5yOpP/Ka/S7Yq0yayFVl1JlPcvhqxlph+Lo=;
	b=gJCfowWewS5yAlE22gEx5YCDFqojSZ7QalPcn9ykh23kYdwAL1vvkqx7ZcNbqnlADNjt
	 VbUqSsxhB6jJC89S7w9up+UvovQgrCQIOuMhizxjFszlzQzvUg9LnbE1LbNslOdms2YD0
	 s0Eqt5L85Dedn/8yD5akjvzSMQBAWIJohDrDyBSahC7oOd6MKMdbSFEly8uuWkKPHg2by
	 jVx0dmDYJi9Tf94/EWFacHmX42wbhW9gkHzNcmrJEWV/lAeMONy+8BMyCUYsnR8N6xQfF
	 T1Md0XuXQgFH6E9LjwsNFOTrgm5df+URcogUHjxL0kJWc6/dCIZq3wWJTMfZDNJqRYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iryXSsXZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B517A606A33F;
	Tue, 22 Dec 2026 20:42:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iryXSsXZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 73B111F000E4;
	Tue, 22 Dec 2026 20:42:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797972132;
	bh=sz+sQQgo5yOpP/Ka/S7Yq0yayFVl1JlPcvhqxlph+Lo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iryXSsXZuMkzQQCX9oWFcXSDT3R0VhY2yBtMcf47VEGREpaIDXQnSnNKPd9322J/U
	 7UCIbZPvBOTThyWojahfu32Qq0eGme5bQK/S4ejJdTiaS3GZj8TqHGyMnmnhxkzt9j
	 UO1ckV38lmhsd4w72tcafmNojJNme/JihYReONPC1KHimgIMbn7Tf/XV4bBlvvEQKV
	 mkRST8V2/WZBapSr2Qim3e8tEkudqxzfw2jHE1lWFT1Me/QMwlaR99Jp3l/frvpsG3
	 FbkUZVZMtlNYNPLCAqCrmOrRK0OBrbg0U/oGgwByG8D/WeRXDLaoCCG7tO1SZQyEw9
	 AYNFxxuljFWEw==
From: Andrii Nakryiko <andrii@kernel.org>
To: bpf@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Cc: catalin.marinas@arm.com,
	will@kernel.org,
	mark.rutland@arm.com,
	linux-perf-users@vger.kernel.org,
	peterz@infradead.org,
	jolsa@kernel.orrg,
	rostedt@goodmis.org,
	mingo@redhat.com,
	acme@kernel.org,
	namhyung@kernel.org,
	linux-kernel@vger.kernel.org,
	leo.yan@arm.com,
	Andrii Nakryiko <andrii@kernel.org>
Subject: [PATCH bpf-next v5 1/4] perf: Make perf_fetch_caller_regs() __always_inline
Date: Tue, 22 Dec 2026 12:42:03 -0800
Message-ID: <20261222204206.847953-2-andrii@kernel.org>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261222204206.847953-1-andrii@kernel.org>
References: <20261222204206.847953-1-andrii@kernel.org>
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

perf_fetch_caller_regs() passes CALLER_ADDR0 to
perf_arch_fetch_caller_regs(), which architectures implement as macros
that also take the frame or stack pointer in place, e.g., with
__builtin_frame_address(0) or current_stack_pointer. All of these are
meant to describe the function calling perf_fetch_caller_regs(), so
they have to be evaluated in it. If the compiler outlined
perf_fetch_caller_regs(), they would be taken one frame deeper, in
perf_fetch_caller_regs() itself.

Make perf_fetch_caller_regs() __always_inline, so this doesn't depend
on the compiler's inlining decisions. GCC and clang already inline it,
so this is not expected to change generated code.

Suggested-by: Mark Rutland <mark.rutland@arm.com>
Signed-off-by: Andrii Nakryiko <andrii@kernel.org>
---
 include/linux/perf_event.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/linux/perf_event.h b/include/linux/perf_event.h
index e1e11500df09..ddd3ad5b265d 100644
--- a/include/linux/perf_event.h
+++ b/include/linux/perf_event.h
@@ -1598,7 +1598,7 @@ static inline void perf_arch_fetch_caller_regs(struct pt_regs *regs, unsigned lo
  * NOTE: assumes @regs is otherwise already 0 filled; this is important for
  * things like PERF_SAMPLE_REGS_INTR.
  */
-static inline void perf_fetch_caller_regs(struct pt_regs *regs)
+static __always_inline void perf_fetch_caller_regs(struct pt_regs *regs)
 {
 	perf_arch_fetch_caller_regs(regs, CALLER_ADDR0);
 }
-- 
2.53.1-Meta

