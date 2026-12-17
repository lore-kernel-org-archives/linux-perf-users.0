Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797538551;
	b=X8LRpY/qjwP14Op7J4KOlICjZIGrEj/hYE+osAffEE3Sk5wJh5OitrSrjJz52Er2mVQw
	 N9gqTgn6/EEkO6K2R0itTCOjVVF2+r1b9vVWo4CXrJeQmJm3T18ltWX74NB+YaqUfWgNr
	 zRJ3PKLLnrPJrIthFyCPzMoOoLNuJdO/8Ehki7MkgrxrM2FnTP1U65agO6m3+/OXZlfc1
	 DjjYAJKB+GIjG1td4tevqZzEdhqi1wEbJ8NXH4l/FcV4LQePZBVfhXmvadWqfcowi7Yt6
	 +FGeHgwpv459Swt6v3P63HLE3YLLefWi9v8UDPnJEAoyYp76aRLq9VNQ1HK4lW6Al3g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797538551;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=lGnvno9cqSxHBoX/5R/1LcaLSk00tggduQX2tGRvPUs=;
	b=0IJbVMLEzbgySWcZewAZHULHFDi7RaHaKR+xlgw6f7CPOrISyPYXVgEs+0OJ6sc26bm4
	 77yKX0wA6Bavj3dy9IbHgbVv34buTcxIraptBQ2RXNABdIxeUPnvx4ol8u2WQtQ0DJ+ZL
	 CdPdxHa+36thCX3tdvfYlrNl45RKBUZMwIq0Thy7J5oTGVfkm65KgABVUQJGbAWfm+ctq
	 sNVrOKYhsQzMpWK+JHJniqpxmqNqnPZMesO87YFZ2vT4vMgjkkmo/Y+ZKsrWzPe901Nw+
	 42d42iJ6XFUdwpnVidN0ENXu4o6WPkvk5ftHzizwA+wyPd6XuH8JTejKMjRSKWdZo0w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S4D8BKCV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31854606A32E;
	Thu, 17 Dec 2026 20:15:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S4D8BKCV
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797538550;
	b=eAwZGh/9Xo3pKt37UL3oRn91XLbu3Ih5aPsRa8pNfP2VOcK/WVujWVin4iAyB9K8JMjm
	 qnpYripqGsigFFnzCwIkkWJqJEPjJg7Q0nE0DmK+38A6LfxDMqZwpDbLPmRUvjHXJz0Qs
	 JtInrNgFJ3aHE9AEhBEJ0MjRlCZ49duSBUbO96JqpqAEuyZ6uausnFUQkOKF82wv3zDNn
	 sAm+Oh9hzlof2qEdJHijeOpybletYn+SdAwcT2JqQB/AvDXguof4x0YhHzxz1oxHEHzKp
	 YOXOVbWnfC6w39wK8krt8mPX2fiysUNz5li+T0Q9SzOImPDKYGKXqIFt/0dxIDFeTsw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797538550;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=lGnvno9cqSxHBoX/5R/1LcaLSk00tggduQX2tGRvPUs=;
	b=r1xMHyHvuUvElgdTXxLgjm724k+7jBdKi4NoZ9EeH73AY+wG5ZQ5dnroBbT6pRNMW73J
	 F34+4V494Nj5YRkupYcWGEsMbN+dHCnfknk6bKTi0uc0rKXezQXGE6CxRaa4f9YOfh3kb
	 SZytzncGN30/fC9BlupGX62xmJV6ZgYlSPnqCPYL/53RRvaqdtBQKLctWleZzLx/DuOIt
	 J6rtmHeXOUii5Qio6B647RVZT3SHNstt2tC9geW/qahUYRSNm6LElm59IoAwZoOWij3Dr
	 E9ylYfTcc3kDdI4PU9tc94fX5qjQ6/CjPJ+P2zXqV+MymlehnRbOlUQ6i8MtrDh1mvA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 88C601F000DA;
	Thu, 17 Dec 2026 20:15:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797538550;
	bh=lGnvno9cqSxHBoX/5R/1LcaLSk00tggduQX2tGRvPUs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=S4D8BKCVsQ/2JSagEOnQM9PfOd+S8d7rhMfqfU/YUM6QnOgTZWjjo+lP0jmZIjVZy
	 fiQh9SWvg2oVG5DdnZx5XXXAmDFeh5x4lOwQrcsRUr/6412S9aIBlJSJjXF/te/QP6
	 DrC73LXCv/YMqpeBu+2+irspQRw+47hkUMekyXaZmDOdqZv9xcykjVywdCxM06V/hX
	 bFMYJcPjJKYVHxTe6DfhOidWL3Hp0PrfNUV3jc9+e1l+4QsjIXojb9fHsL1SxkRE/i
	 PlzXbjx3Sjlpl3ieemT1bK0FnpVTRugVLdD3bf+M0qWQHbmn1G8i7oU+byVR4x3Gud
	 1c2b/iU3KSTpg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 142AE41280;
	Thu, 17 Dec 2026 20:15:49 +0000 (UTC)
From: Jacob Lefkowitz via B4 Relay <devnull+jlefkowi.akamai.com@kernel.org>
Date: Thu, 17 Dec 2026 20:15:33 +0000
Subject: [PATCH 2/3] perf jevents: add Zen 5 data fabric CXL BW events
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261217-b4-pcie-and-cxl-metrics-v1-2-8de65fab1d20@akamai.com>
References: <20261217-b4-pcie-and-cxl-metrics-v1-0-8de65fab1d20@akamai.com>
In-Reply-To: <20261217-b4-pcie-and-cxl-metrics-v1-0-8de65fab1d20@akamai.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
 Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, 
 Adrian Hunter <adrian.hunter@intel.com>, 
 James Clark <james.clark@linaro.org>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
 mpelland@akamai.com, bchaney@akamai.com, jacoblefk@gmail.com, 
 Jacob Lefkowitz <jlefkowi@akamai.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=3725;
 i=jlefkowi@akamai.com; h=from:subject:message-id;
 bh=n850YsfqTheHTC10Yd6J/5bwpTqaCN8SUtfvdGcpnxU=;
 b=owEBbQKS/ZANAwAKAdLKfgzjwTS1AcsmYgBrJELykUO1LP8ecdi7fKR5B5pQ6Ev96oCnh3boa
 FCzr9ZjNvOJAjMEAAEKAB0WIQQKFmVpIhg7hFI7scTSyn4M48E0tQUCayRC8gAKCRDSyn4M48E0
 tdqKD/9J/wFl2Z155wPLP8X/I67kPyzRMjbJY0Nnzy0bUMGY7T5JX6hNLDP/D8c/0yRE2wWycNF
 u6LjiOpfBtsg2wkT+/1JNw0Eli3aEGqEk+B/9frYGQ4yri3P8AoxCyMD8gtPz+M25AMkacjq3jt
 6Ox29fSFnvdUwSaD8gWNfWnneMgb/JMcvwshHnXFd5cxyGIIkHwTBOfDpCGo/jNEm1wPOH5inhQ
 6lTnB+4IE+5hnoqXWQXaYXNeX32AsKGAkpXZnUZZP+iCHNzjvitFr+vuGxCXhzypqly95MsmlK9
 tKbSQGFj1n/sIjhyurfOlzgWlSsb9XNID1YUDlihbA29P62JW3nIuqo1xfBb2HrOn3dWYViooEN
 z0rIsJY+NuotIXztrfTFNcKvXOEvL0kAgV9Sku5ekQ6g32JRu6WvKWWpk0jhJ5nFXzVTU3NWCGF
 PrXJckYBTUCitQI1O897KeGHMJnMNqfwBfbHJ66l/nf0fDmyhZx1mrzIXSWz79oDN6ACW0nbfPX
 urKlTzdRyNqIadyaMAuO35pYyCkYgV5/J9CMXlI+E53+yIwLvXLCE0VyKyhEZaROQSJkUCWMmSZ
 i50rrmzToQuiEnFyuf8PxIuFqMf5GdMS5M+YYhKKJ1Fj8N8Lo1n8edAAz7ZWuQM5+rimp8bcZ7X
 6gDE2DHKncuNNOQ==
X-Developer-Key: i=jlefkowi@akamai.com; a=openpgp;
 fpr=0A16656922183B84523BB1C4D2CA7E0CE3C134B5
X-Endpoint-Received: by B4 Relay for jlefkowi@akamai.com/default with
 auth_id=1357
X-Original-From: Jacob Lefkowitz <jlefkowi@akamai.com>
Reply-To: jlefkowi@akamai.com
Content-Transfer-Encoding: 7bit

From: Jacob Lefkowitz <jlefkowi@akamai.com>

Add AMD Zen 5 Data Fabric events for tracking CXL memory read and write
bandwidth across the four CXL instances.

The list of events added are:
- local_or_remote_socket_read_data_beats_cxl_(0|1|2|3),
- local_or_remote_socket_write_data_beats_cxl_(0|1|2|3)

Each event counts 64-byte data beats transferred over a CXL link using
event codes 0x31f, 0x35f, 0x39f, and 0x3df--representing 0-3,
respectively--with UMasks 0xffe (read) and 0xfff (write).

Event descriptions, event codes, and unit masks can be found in Sections
8.1.1 through 8.1.5.2 of the PPR for AMD Family 1Ah Model 02h, Revision
C1 Processors.

Signed-off-by: Jacob Lefkowitz <jlefkowi@akamai.com>
---
 .../pmu-events/arch/x86/amdzen5/data-fabric.json   | 64 ++++++++++++++++++++++
 1 file changed, 64 insertions(+)

diff --git a/tools/perf/pmu-events/arch/x86/amdzen5/data-fabric.json b/tools/perf/pmu-events/arch/x86/amdzen5/data-fabric.json
index fa06569d881d..cfc9eb191092 100644
--- a/tools/perf/pmu-events/arch/x86/amdzen5/data-fabric.json
+++ b/tools/perf/pmu-events/arch/x86/amdzen5/data-fabric.json
@@ -1630,5 +1630,69 @@
     "UMask": "0xf3e",
     "PerPkg": "1",
     "Unit": "DFPMC"
+  },
+  {
+    "EventName": "local_or_remote_socket_read_data_beats_cxl_0",
+    "PublicDescription": "Read data beats (64 bytes) for transactions between local or remote socket and the CXL interface at Link 0.",
+    "EventCode": "0x31f",
+    "UMask": "0xffe",
+    "PerPkg": "1",
+    "Unit": "DFPMC"
+  },
+  {
+    "EventName": "local_or_remote_socket_read_data_beats_cxl_1",
+    "PublicDescription": "Read data beats (64 bytes) for transactions between local or remote socket and the CXL interface at Link 1.",
+    "EventCode": "0x35f",
+    "UMask": "0xffe",
+    "PerPkg": "1",
+    "Unit": "DFPMC"
+  },
+  {
+    "EventName": "local_or_remote_socket_read_data_beats_cxl_2",
+    "PublicDescription": "Read data beats (64 bytes) for transactions between local or remote socket and the CXL interface at Link 2.",
+    "EventCode": "0x39f",
+    "UMask": "0xffe",
+    "PerPkg": "1",
+    "Unit": "DFPMC"
+  },
+  {
+    "EventName": "local_or_remote_socket_read_data_beats_cxl_3",
+    "PublicDescription": "Read data beats (64 bytes) for transactions between local or remote socket and the CXL interface at Link 3.",
+    "EventCode": "0x3df",
+    "UMask": "0xffe",
+    "PerPkg": "1",
+    "Unit": "DFPMC"
+  },
+  {
+    "EventName": "local_or_remote_socket_write_data_beats_cxl_0",
+    "PublicDescription": "Write data beats (64 bytes) for transactions between local or remote socket and the CXL interface at Link 0.",
+    "EventCode": "0x31f",
+    "UMask": "0xfff",
+    "PerPkg": "1",
+    "Unit": "DFPMC"
+  },
+  {
+    "EventName": "local_or_remote_socket_write_data_beats_cxl_1",
+    "PublicDescription": "Write data beats (64 bytes) for transactions between local or remote socket and the CXL interface at Link 1.",
+    "EventCode": "0x35f",
+    "UMask": "0xfff",
+    "PerPkg": "1",
+    "Unit": "DFPMC"
+  },
+  {
+    "EventName": "local_or_remote_socket_write_data_beats_cxl_2",
+    "PublicDescription": "Write data beats (64 bytes) for transactions between local or remote socket and the CXL interface at Link 2.",
+    "EventCode": "0x39f",
+    "UMask": "0xfff",
+    "PerPkg": "1",
+    "Unit": "DFPMC"
+  },
+  {
+    "EventName": "local_or_remote_socket_write_data_beats_cxl_3",
+    "PublicDescription": "Write data beats (64 bytes) for transactions between local or remote socket and the CXL interface at Link 3.",
+    "EventCode": "0x3df",
+    "UMask": "0xfff",
+    "PerPkg": "1",
+    "Unit": "DFPMC"
   }
 ]

-- 
2.53.0


