Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796660170;
	b=Jkwuzt4SNy+IvRuwEFp18pjT3gP76fzn1J7hHkGdIhKLavfmwUcGs08Dn/roepL5+Ve5
	 FleJ4OyFLA70zz2AkKcVMTg5+g35+EGi+4XycKkDlfoaTcoyOfp+wm2rTZ6szFMgI2+36
	 90YSHTuqrtjKu1VVIwAbtkKH5ho+PcI1Vw09lIQ7CfUnFIb/23BVGdzvgrgGh6UZ6FOCD
	 SXdGwW7bAYfWqY7pOAU1Iyj+qtP8RtTL6X8JLnWIZP7BwEm/hEqqINiyng0Y28wWzZSzT
	 hDDMEUlzx9eYxfw5W8axlRnXk4Gfkx55uCOuebH9gEyOZamuPNLwQkVwjYv12uQOLqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660170;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=58UBh584PpBotdIo4524OBGK5IkaZlajOBmvdFESBxc=;
	b=ydUr0f1JsZBCUGCcmMdNFcZXi1vZi/Imim8H11sIRUEzsT2+BpzLjhDoqap1jXLYjoXj
	 XjkVlDv3xwd9QPkQfuOrDhlW0gdsgCRq+9dCwvr16womY3a4tK3zApiXC/WbJQe7CPUwu
	 yylxs+D6hsGTvV9dA6l1Hj/FqOGzp8UCjdinAUZ4oPr7EVmYELbtvIMwfsdS1+tdbs5Ht
	 L4xbTxW4O/pB/orMBoNXP9tBexjSRU6USQFlAtKjVLHwJKy2rpMZY9QJpPmXFIjYGrNmd
	 n3oM8G5lE8rw5sM0dXT8Ri3hf4oMYoxnQszSAQ0ASg77qAJ5dOOcJ0h8SG6TO6F8YCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BFRr43HI;
	arc=none smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC5A6606A336
	for <linux-perf-users@vger.kernel.org>; Mon,  7 Dec 2026 16:16:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC5A6606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BFRr43HI
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b3402105b9so22668247b3.0
        for <linux-perf-users@vger.kernel.org>; Mon, 07 Dec 2026 08:16:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796660169; x=1797264969; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=58UBh584PpBotdIo4524OBGK5IkaZlajOBmvdFESBxc=;
        b=BFRr43HIBUoqA4tFDFvkMv2hmkmf029qb8xO8fHQ78N0bRXs+9Kj+3WxDlNcv8n2tK
         CN62Bgea+vI6nfhBnhdvwv+IKTCDBmQDjkbYwZeGVpZZvUdhVHHdKwPr9mpSBk8Bbgqo
         nd9ZssvUqEo6JMSIqt4K0Ug6OcrI9UBcRgAwoOz9oItGDlpUSMVEp8GXI6g1u8miju85
         0nQaGDpKBaY4q6gN1a0zwARcAo01EULE13Wwj47XxhPYBpFSgsrQ/ZCM5eYHMWrBLvxo
         E4op34Q/ZIE3Jc3eETeoeCSfcnYDep+X40VHjgOX65OzrGCx61U2/TV3IjuHQejkek5M
         nRhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796660169; x=1797264969;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=58UBh584PpBotdIo4524OBGK5IkaZlajOBmvdFESBxc=;
        b=XoFRWO/u06uXJWMUk47CQlv41CnLHKs19CynxcbkHOjrPD2KDmOfoYu78hE2MBoePg
         Xb2zVwxLW+PXH6vF7Ay0SX6PqK87+QahvrRWuAtDlaU0bE3diWt+mIT0rcKZUfo8rdqH
         Ghttn3GEs/rQ0SllK3398pOEAE5p0clFANbPtE6VDt3YYVhC/k/n5admDlHhiyjMedY+
         yOjMAWVJHjJ46VTn2dg2uVRrsEYB/tyZxakcvUMTG+snl0i6woN1pKLhrY9dcyNpVWPM
         R3AmUqASVwz78Y4PRdhvOwuqZFeUAVyMUe7BDrYUJC1STlKYsut9EVMv04VbzLavHhKk
         XOAA==
X-Forwarded-Encrypted: i=1; AL+hErHGIJstPG0sLYTfYnc8Sp7WoWy3B7JHTmtk+uNSI5L6MXOAk6WL4Pi6dovHezz7pZLlZv73fVe3SNYpTbdp49pp@vger.kernel.org
X-Gm-Message-State: AB4q+uE72HE/wGTWaFtQihLnR6jbehMLuLt+Z+c0pnhEHrba6K01eefT
	6W3/qiv9gKAqbtThQDMkciJvEu4ZwSZQEhmeCmoIiXWwgWGP+7nQkdFm
X-Gm-Gg: AZFdTZd3TaW5nT3SBkIbFPwt2nWF0aoiUXuWgnojHHGPSh2IQ+ttV6SVH6h9bSHJmFX
	71K0qJJI+wHwgRkFUjwtxjsgbuj5sAiMkhMv2yqp7JzHpYiApJK90gvn/wVknQNI5qjlj1ZMMSa
	q7Z44lRRD+KArr2/OgwAchlZmt6JxwV5oReU12RsF/YVc7Zwi7fDnLQfjBEM9KJX/p8D48p1EBp
	pfH5+N55xeOPg9jCSdgMmBstGGDViNfScpfSOBx+Xq9AySISIVMH8RuTJxznT1YTYDGKIzesanN
	YwO/Izj3EIiV3fWoWnlvTgRmDZQIjsM0uNidslW1JYSzTtvqi9QqH3/wRnl0hIgrnRCoAVc2ByS
	36l1KcLzL6ZdFfFb3NnptkI3q597uVw1abma1B+O8s//0BVsUJVdc+PW6sJqb59ukYbtrwgM8Au
	2Yv7wALzapjUquoPilhkyDweIqt/yqLLkWh0D/t4/W6WnfwSienXv9HRHPmq0cfrmlbVmXVgnDY
	Y3Wf/d+k4T9pJ9khDyy+yU7p+4dIf7U4ixVZhfsuAwrs91v9GaIw3sSEs1Zu3touqtbTbXBCV5u
	vOemrNaz7jBweSwct3kzJJnj202r8RE9VgvTmSrTywkkBTZypPOVqh7TEUyhK6VP/VibkonUEoD
	Bs84kcqC3tl4MXsqixnxp95erQu+6P2sufxFJdl0AWHs=
X-Received: by 2002:a05:690c:4885:b0:8b4:db2c:dd69 with SMTP id 00721157ae682-8b658c1289bmr41569847b3.0.1796660168634;
        Mon, 07 Dec 2026 08:16:08 -0800 (PST)
Received: from codey.elf-ladon.ts.net ([2600:1700:22f5:3930::a])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660dc3662sm48509567b3.34.2026.12.07.08.16.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:16:08 -0800 (PST)
From: Lalit Maganti <lalitmaganti@gmail.com>
To: acme@kernel.org,
	namhyung@kernel.org,
	irogers@google.com
Cc: adrian.hunter@intel.com,
	james.clark@linaro.org,
	jolsa@kernel.org,
	mark.rutland@arm.com,
	alexander.shishkin@linux.intel.com,
	peterz@infradead.org,
	mingo@redhat.com,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Lalit Maganti <lalitmaganti@gmail.com>
Subject: [PATCH v2 1/4] perf python: Add is_kernel attribute to callchain_node
Date: Mon,  7 Dec 2026 16:15:58 +0000
Message-ID: <20261207161601.1483420-2-lalitmaganti@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207161601.1483420-1-lalitmaganti@gmail.com>
References: <20261207161601.1483420-1-lalitmaganti@gmail.com>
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

Scripts that convert callchains to other formats often need to know
whether a frame is in the kernel. A callchain_node only has the DSO
name, so gecko.py guesses from names like "kallsyms", "/vmlinux" and
".ko", which misses kernel DSOs named anything else.

Add an "is_kernel" attribute that is true when the frame's DSO is a
host or guest kernel DSO.

Signed-off-by: Lalit Maganti <lalitmaganti@gmail.com>
---
 tools/perf/python/perf.pyi | 1 +
 tools/perf/util/python.c   | 9 +++++++++
 2 files changed, 10 insertions(+)

diff --git a/tools/perf/python/perf.pyi b/tools/perf/python/perf.pyi
index 525d34ed08dc..a206501c85d2 100644
--- a/tools/perf/python/perf.pyi
+++ b/tools/perf/python/perf.pyi
@@ -354,6 +354,7 @@ class callchain_node:
     symbol: str
     dso: str
     sym_offset: Optional[int]
+    is_kernel: bool
 
 class callchain:
     """Sequence of callchain frames."""
diff --git a/tools/perf/util/python.c b/tools/perf/util/python.c
index abb34776bb83..2a9eb3fccb40 100644
--- a/tools/perf/util/python.c
+++ b/tools/perf/util/python.c
@@ -988,11 +988,20 @@ static PyObject *pyrf_callchain_node__get_sym_offset(struct pyrf_callchain_node
 	return PyLong_FromUnsignedLongLong(addr - pnode->ds.sym->start);
 }
 
+static PyObject *pyrf_callchain_node__get_is_kernel(struct pyrf_callchain_node *pnode,
+						    void *closure __maybe_unused)
+{
+	struct dso *dso = pnode->ds.dso ?: (pnode->map ? map__dso(pnode->map) : NULL);
+
+	return PyBool_FromLong(dso && dso__kernel(dso) != DSO_SPACE__USER);
+}
+
 static PyGetSetDef pyrf_callchain_node__getset[] = {
 	{ .name = "ip",         .get = (getter)pyrf_callchain_node__get_ip, },
 	{ .name = "symbol",     .get = (getter)pyrf_callchain_node__get_symbol, },
 	{ .name = "dso",        .get = (getter)pyrf_callchain_node__get_dso, },
 	{ .name = "sym_offset", .get = (getter)pyrf_callchain_node__get_sym_offset, },
+	{ .name = "is_kernel",  .get = (getter)pyrf_callchain_node__get_is_kernel, },
 	{ .name = NULL, },
 };
 
-- 
2.56.1

