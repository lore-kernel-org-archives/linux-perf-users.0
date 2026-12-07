Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796678920;
	b=aKq9Pcl/SpS9CWRH4OK6Y7HA+AZiH2FLZIjeDl4wIbtFW+pJdZJJkiYeZDd2prJW3eV9
	 rpogVoW1uzFq+Gd8n1b/W4FytN+bk+XKdoqoqi2rkEfs8Vk45HYvpx8l6A8GvUZnFL2VU
	 w0pT1R1jkZ86rJx5l18aVzkEHLyifFgOpI9u/7XvBjdUzV84rL0cneCwa7g6FE6Nqg3g3
	 8R3c9uqu4cX1K1k3sBxwbfiXdDDksvCzz7YRitpMf13evjQ4J2Az9BBT0rdVq8UeMxvsL
	 e8/4CFxXW31kQcuUcgcDLor+dRcq1hJ9lIoKhtV+sbIGnIf5sunZYZUqEe7qginsVKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796678920;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=k8mDVdr7lx43ru9hEoQSk7HNQc6qiFg4qHhG4lO6vbg=;
	b=ewzuBwgwn0w+8hk4UZND55IrfGnE15Mf4qxaYJUvmkAYGJDZpbi9GeGxxLdmW8j0V9NH
	 pCSomTIiIRGL2OVc4vI8TzwD93RbKYs21vZqaTnoUNh9rNeCaemnfQWg2fZavU8uaRfL0
	 M75965gUKmXYRlgkJNy38VUOu0njXjzQtTJlGoL0AXhsg7tIs6FuVOf7BLfK3csBd830C
	 njVdslOiGcg0IOX+61zi8gP/LsBtsw7GMJ2dE/5Uz/BMlMGg9GjnhYXWZ/2MM5W/Pyy7M
	 bJvB44dUQ/wC73nTd4uAgnkXX+Vn6GNQGjs01yDf+GyHD+rSMHRA/0PviRC74onJXDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hr4L8nKy;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFFB2606A68B
	for <linux-perf-users@vger.kernel.org>; Mon,  7 Dec 2026 21:28:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFFB2606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hr4L8nKy
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-4c7f887ac6bso6821510b6e.3
        for <linux-perf-users@vger.kernel.org>; Mon, 07 Dec 2026 13:28:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796678918; x=1797283718; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k8mDVdr7lx43ru9hEoQSk7HNQc6qiFg4qHhG4lO6vbg=;
        b=hr4L8nKyETlifQ2C1I9r3BSqDWcODd+lTphg30z/HWb9Z80TMBoMxxTuJ743fIkKBR
         9Vw8gYLU5J3UbgQJoYswvuyMQxZ5i5nn87n/U4XYm7d1dclbbOC9ETOBShUBbbTYLVP4
         r7wvqS3nUFbSNXbWv2N1bmBqWOy40s407dEKv4kXQFol36a9f5X0HysEVcyZLhk5dHaR
         IkqOCXFR68vgC0q8JukGgC0tFNhgW1mv3GVvk6eANJ64YzdPwvDeuSfMDpVjT/3H1G63
         Z6h2j0/OLDJx5EF5ffNjVKN2OUQeWMjupMVt3g1S3o0O9Uluy+ldu+2m0mwzQ+UJUGwX
         TrHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796678918; x=1797283718;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k8mDVdr7lx43ru9hEoQSk7HNQc6qiFg4qHhG4lO6vbg=;
        b=nAybLUfPCYJxjbbH+cBbF51RmPlYihrVVe8CRcRmuRaBu8Ebo2iKqZMdT+g3baWuBJ
         FmSAxL6HaxrH3Fhnswko6sCVvZCU6J0uG9ElSiDQkByOPFcDzGGbV3BQQZ1J2TSRCQtw
         060EdN9MXCVr+q890LjIgaiW8qKlYZsRb1F0km4Upz28R0ckokl9VA/dsTbi84MnJJuS
         12PnMEBCb4yW6CxX2c7nb6YDfym0hvbyKAx4X3e3PfjZ4vPRF/Yabdww+ZCXgPpvicrK
         qJVAdDdJZfJME1TjK6PKcNVZr0wW2dc4DznTIqVtN2TMLkwKqHD420+z3EbbXba9rK40
         KTuQ==
X-Forwarded-Encrypted: i=1; AL+hErELGS0lzC1/bThe8JKWUpONk5pkTDK6ewpG3TQdT4t2Ik/7nVynMs7i34e3bUJAfUDuFFUkFXA9Xo9I8R1lUa9G@vger.kernel.org
X-Gm-Message-State: APuU4Z8aMgVUTRcVzkRQBumHgpu41esLrNi2gnuUov49nmTg9Xi7xvca
	z/DgaeLwda5ZbBCtK5i/+bkD8E/PXUfirwhP+cXLYLpQsFxNbl/0q/x9Y8qvTL2oHvaxXPgYoUA
	avjn2U6OqUQ==
X-Received: from oigv2-n1.prod.google.com ([2002:a05:6809:6c2:10b0:4f4:549a:d85d])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:1986:b0:572:72d4:9ac9
 with SMTP id 5614622812f47-57f207be25cmr10369808b6e.27.1796678917695; Mon, 07
 Dec 2026 13:28:37 -0800 (PST)
Date: Mon,  7 Dec 2026 13:28:11 -0800
In-Reply-To: <20261207212817.1541814-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261207212817.1541814-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261207212817.1541814-5-irogers@google.com>
Subject: [RFC PATCH 4/9] tools include: Add linux/uaccess.h stub for userspace tools
From: Ian Rogers <irogers@google.com>
To: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	linux-perf-users@vger.kernel.org
Cc: peterz@infradead.org, jpoimboe@kernel.org, rostedt@goodmis.org, 
	mingo@redhat.com, acme@kernel.org, namhyung@kernel.org, mark.rutland@arm.com, 
	alexander.shishkin@linux.intel.com, jolsa@kernel.org, adrian.hunter@intel.com, 
	james.clark@linaro.org, nathan@kernel.org, ndesaulniers@google.com, 
	morbo@google.com, justinstitt@google.com, llvm@lists.linux.dev, 
	pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	linux-riscv@lists.infradead.org, jremus@linux.ibm.com, wnliu@google.com, 
	dylanbhatch@google.com, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Add a minimal tools/include/linux/uaccess.h providing a no-op
might_fault() stub so userspace tools under tools/ can compile shared
kernel code that includes <linux/uaccess.h>.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/include/linux/uaccess.h | 9 +++++++++
 1 file changed, 9 insertions(+)
 create mode 100644 tools/include/linux/uaccess.h

diff --git a/tools/include/linux/uaccess.h b/tools/include/linux/uaccess.h
new file mode 100644
index 000000000000..5a9e6bf4cfb5
--- /dev/null
+++ b/tools/include/linux/uaccess.h
@@ -0,0 +1,9 @@
+/* SPDX-License-Identifier: GPL-2.0-only OR MIT */
+#ifndef _TOOLS_INCLUDE_LINUX_UACCESS_H
+#define _TOOLS_INCLUDE_LINUX_UACCESS_H
+
+#ifndef might_fault
+#define might_fault() do { } while (0)
+#endif
+
+#endif /* _TOOLS_INCLUDE_LINUX_UACCESS_H */
-- 
2.56.1.987.g2ec0ab4260-goog

