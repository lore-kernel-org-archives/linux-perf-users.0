Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796888972;
	b=P9u9cZZXDEhkA0dll5jKHIgQiHwy/PDhkngJO17VSmb0Ja4nHD6/wARYpuOISsaioS0I
	 BWfOGTt6QMoZqrseEpiK3CgtpLTwE3zP+/Z06NbQ/1xWSTLkQIWgWrPvOUKDkHXs5JjIZ
	 tWi43Qy+uDht2zu2U2S49GIVTlTUrGF1UcIX+y6BaGQCFr8nQC9AckU7ca8e2etNrNlNa
	 BycvV8zRbyx56770XA3XOOvA36y9+hOeq+tZT7dMJaomoqNdojZLdqWEQHsS3kUwcnNip
	 KrqBjEZ2LVoAigMnqibiQMFsTnMBTfaarchjkz5cDhuXCHfmx5JDSSrLkW7kaQT6v/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796888972;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=moA0QTqQUdh19aYVN0HgTcyLRtRB3dpmiGw6D9l5UyQ=;
	b=p42et+OSRjJv8KJXIixX7wdQaqWVwZPvNZ2gM7G6BDfcWXkBgbfJDLPBNibp4BV/z7+e
	 6njOLhBJc70kqGULWRSx2YS7xz0dVeJgJ1jX6/UYzvlUJYmlq0XldX/VVKUo/ysVmhzEc
	 99o+fU5yaea6wfkw5XRjj0Jw80UhP8ZUdzaFHHeGkXUpqBo1pFmQxXd0/ey+mfFlIF407
	 8WQPtQypRXsr3HXLGZ+cZQzx8OmTTeisEuD2fvBf8urWCjYSJpaqiCAbpBev5G4GScgG3
	 tHqgLXawnUXdiAS5dTeoPhiRRVg+zDxv2HeZwLzOB8ENU6o2KVNFd9d3QEEm5lxhi4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AeUb74Ea;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C074960A2602;
	Thu, 10 Dec 2026 07:49:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AeUb74Ea
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A5101F00A06;
	Thu, 10 Dec 2026 07:49:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796888972;
	bh=moA0QTqQUdh19aYVN0HgTcyLRtRB3dpmiGw6D9l5UyQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AeUb74Ea6KmG9+KuM6mFvn9WWXJaJ6HIp8fJbim2C/YswFQAW6ZZzsAjNVKfv+EEK
	 +onisSeGXCaT3HkOMQ2rxdWWf0ry7ACJckcChE4WaJ+fqrTYFZdVWg6QssyRho/Stb
	 f5B3XtqKglgt9e1TLqzWwmzoGWe/n5Lj6qkqDCb7eyRHakn1JbJ0jvdYuEV/aR5vvW
	 u3T4yOOJeX+YN2JweDeDaKZge8Bu+PuhcaCVAjmhc2M/u9U2cp6gKlMQPnlypzdhm1
	 cSevVRKNdOZp1vZCYIRIrAbP0k2wBdl9QFiReL1jAX4ckJW9/+hfQiE/RprNslXyjw
	 S5HoMug3On0kw==
From: Namhyung Kim <namhyung@kernel.org>
To: Arnaldo Carvalho de Melo <acme@kernel.org>
Cc: Ian Rogers <irogers@google.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@kernel.org>,
	LKML <linux-kernel@vger.kernel.org>,
	linux-perf-users@vger.kernel.org,
	Alireza Haghdoost <haghdoost@uber.com>
Subject: [PATCH v2 07/26] perf dso: Make dso__data_file_size() static
Date: Wed,  9 Dec 2026 23:49:07 -0800
Message-ID: <20261210074926.84472-8-namhyung@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261210074926.84472-1-namhyung@kernel.org>
References: <20261210074926.84472-1-namhyung@kernel.org>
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

dso__data_file_size() has no callers outside dso.c, so remove its
declaration from dso.h and make it static.

Signed-off-by: Namhyung Kim <namhyung@kernel.org>
Tested-by: Alireza Haghdoost <haghdoost@uber.com>
---
 tools/perf/util/dso.c | 2 +-
 tools/perf/util/dso.h | 1 -
 2 files changed, 1 insertion(+), 2 deletions(-)

diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
index 106adc85cb63d512..994b19f0639c4db5 100644
--- a/tools/perf/util/dso.c
+++ b/tools/perf/util/dso.c
@@ -1368,7 +1368,7 @@ static int file_size(struct dso *dso, struct machine *machine)
 	return ret;
 }
 
-int dso__data_file_size(struct dso *dso, struct machine *machine)
+static int dso__data_file_size(struct dso *dso, struct machine *machine)
 {
 	if (dso__data(dso)->file_size)
 		return 0;
diff --git a/tools/perf/util/dso.h b/tools/perf/util/dso.h
index 16581d7f2368ccbd..254e26627a2d3ad7 100644
--- a/tools/perf/util/dso.h
+++ b/tools/perf/util/dso.h
@@ -944,7 +944,6 @@ bool dso__data_get_fd(struct dso *dso, struct machine *machine, int *fd)
 void dso__data_put_fd(struct dso *dso) __releases(&dso__data_open_lock);
 void dso__data_close(struct dso *dso) __must_not_hold(&dso__data_open_lock);
 
-int dso__data_file_size(struct dso *dso, struct machine *machine);
 off_t dso__data_size(struct dso *dso, struct machine *machine);
 ssize_t dso__data_read_offset(struct dso *dso, struct machine *machine,
 			      u64 offset, u8 *data, ssize_t size);
-- 
2.56.1.987.g2ec0ab4260-goog

