Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797206678;
	b=Z5q8/AB12QwTLxh6yrXznPvUX2I/8h6VNcVZD2envsM9K0US73ebCM2R+3mkcKiAXYgA
	 aRCUY0dVjlXBGwHZ6RmjPkbmMwraw1SbZDu/Ba11JHYVnbQK3jvI7ESr6f2lwnESxv7/2
	 tauO0rNNCa0FfdVG7qvy8ntmuqj5nqUq6NmHvscx06WqgO/DkbnummvQkPeYfmORnfcsX
	 o0Dt2gp7r2LISOJ3Nzsg5sicat6xfh1fBQ4zD6kkUK7Mrkkos4nK5ZHrRk3Ziu30AZ4JS
	 2tvniOb2+uzgbsQY7Ec7+Wz140HJD6mn8LJOUKO6uf2shMmUKskSRfEchsrUQX6PTLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797206678;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=tGMxqHtre0IIO1aVsgUxhX+kWVYrT6YrcC1z2nJpsC4=;
	b=x0oCa5PtmY/OxSyjQFX5bp3kOZvYTi7B0D+QovzbD+9NA6EeEFWvpF4MJT5xr+6666n1
	 TOKY5ZKjRZfTA2vDJf9bZJWxiSqnqW6MzBjoZgPIyGYRWocAoHYvdww4sw0JBEtiifW9p
	 7wguRkGXb/RdM5l8ho53T911QzAF1Txkxj5veYCQbAzd4GN0FRjBPNLM/15VZ7By0/+qk
	 gY1W2D10kqhRXFMxSjERbigGPm2wuWgEyTWHPySITJ8yxzhRgQN1U3dEJj/2sOA0dW+7y
	 cvytJHHs08wzpqmPnE2y8klGPVmqc5vu4kDG9PSxsBlInz+XZZFzwsNqR8RWzNxwa0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rq6k0Rrg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8844606A687;
	Mon, 14 Dec 2026 00:04:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rq6k0Rrg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C63251F01570;
	Mon, 14 Dec 2026 00:04:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797206678;
	bh=tGMxqHtre0IIO1aVsgUxhX+kWVYrT6YrcC1z2nJpsC4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Rq6k0RrgWdvwR8n1G5XoK+c2JCThSvg9DUJByyc58//PNfKHXzR32KgfWnVEfkVtS
	 XcDUvlwkgVLU8frVJDXP+BKStHrcJDOqKe1CaBiiyKHWWUb5J9Rm2wxmEn8djM9XtQ
	 kEuRRrkm5ZGPrkpX4ZSG/fvFXAZ7TyGrxdyNcCelpkLUumcQdEzehYKvcxFTqNUEIY
	 GinDkxOOcHDT7yY3Iv5TWv1iol1jXE81MwAAoF6DVxkQRAdYAM01Khbms471nYLsZf
	 BfwupimhL0Y+fiO0S8Wry4pbIiUudxyOZrXIvVxsMivLNGvAJ6jJ0wZ4WiiqA4pVD0
	 kAd5qi6O5xNCA==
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
Subject: [PATCH v4 09/26] perf dso: Add dso__data_is_open() helper
Date: Sun, 13 Dec 2026 16:04:03 -0800
Message-ID: <20261214000421.407395-10-namhyung@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261214000421.407395-1-namhyung@kernel.org>
References: <20261214000421.407395-1-namhyung@kernel.org>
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

Add dso__data_is_open() helper taking enum dso_binary_type and use it
in tests/dso-data.c instead of checking dso__data(dso)->fd directly.
This prepares for supporting per-binary-type data caches and file
descriptors.

Tested-by: Alireza Haghdoost <haghdoost@uber.com>
Signed-off-by: Namhyung Kim <namhyung@kernel.org>
---
 tools/perf/tests/dso-data.c | 12 ++++++++----
 tools/perf/util/dso.c       | 11 +++++++++++
 tools/perf/util/dso.h       |  1 +
 3 files changed, 20 insertions(+), 4 deletions(-)

diff --git a/tools/perf/tests/dso-data.c b/tools/perf/tests/dso-data.c
index 6ef59929e6c03df2..edcecc73235e615c 100644
--- a/tools/perf/tests/dso-data.c
+++ b/tools/perf/tests/dso-data.c
@@ -297,14 +297,16 @@ static int test__dso_data_cache(struct test_suite *test __maybe_unused, int subt
 	}
 
 	/* verify the first one is already open */
-	TEST_ASSERT_VAL("dsos[0] is not open", dso__data(machine.dsos.dsos[0])->fd != -1);
+	TEST_ASSERT_VAL("dsos[0] is not open",
+			dso__data_is_open(machine.dsos.dsos[0], DSO_BINARY_TYPE__SYSTEM_PATH_DSO));
 
 	/* open +1 dso to reach the allowed limit */
 	fd = dso__data_fd(machine.dsos.dsos[i], &machine);
 	TEST_ASSERT_VAL("failed to get fd", fd > 0);
 
 	/* should force the first one to be closed */
-	TEST_ASSERT_VAL("failed to close dsos[0]", dso__data(machine.dsos.dsos[0])->fd == -1);
+	TEST_ASSERT_VAL("failed to close dsos[0]",
+			!dso__data_is_open(machine.dsos.dsos[0], DSO_BINARY_TYPE__SYSTEM_PATH_DSO));
 
 	/* cleanup everything */
 	dsos__delete(&machine.dsos);
@@ -381,7 +383,8 @@ static int test__dso_data_reopen(struct test_suite *test __maybe_unused, int sub
 	 * dso_0 should get closed, because we reached
 	 * the file descriptor limit
 	 */
-	TEST_ASSERT_VAL("failed to close dso_0", dso__data(dso_0)->fd == -1);
+	TEST_ASSERT_VAL("failed to close dso_0",
+			!dso__data_is_open(dso_0, DSO_BINARY_TYPE__SYSTEM_PATH_DSO));
 
 	/* open dso_0 */
 	fd = dso__data_fd(dso_0, &machine);
@@ -391,7 +394,8 @@ static int test__dso_data_reopen(struct test_suite *test __maybe_unused, int sub
 	 * dso_1 should get closed, because we reached
 	 * the file descriptor limit
 	 */
-	TEST_ASSERT_VAL("failed to close dso_1", dso__data(dso_1)->fd == -1);
+	TEST_ASSERT_VAL("failed to close dso_1",
+			!dso__data_is_open(dso_1, DSO_BINARY_TYPE__SYSTEM_PATH_DSO));
 
 	/* cleanup everything */
 	close(fd_extra);
diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
index 2273627775193ed0..c9603e886b494932 100644
--- a/tools/perf/util/dso.c
+++ b/tools/perf/util/dso.c
@@ -1011,6 +1011,17 @@ static void try_to_open_dso(struct dso *dso, struct machine *machine)
 		dso_data->status = DSO_DATA_STATUS_ERROR;
 }
 
+bool dso__data_is_open(struct dso *dso, enum dso_binary_type type __maybe_unused)
+{
+	bool open;
+
+	mutex_lock(&dso__data_open_lock);
+	open = dso__data(dso)->fd >= 0;
+	mutex_unlock(&dso__data_open_lock);
+
+	return open;
+}
+
 /**
  * dso__data_get_fd - Get dso's data file descriptor
  * @dso: dso object
diff --git a/tools/perf/util/dso.h b/tools/perf/util/dso.h
index d6feeedb2df59d11..562f0e849463a641 100644
--- a/tools/perf/util/dso.h
+++ b/tools/perf/util/dso.h
@@ -939,6 +939,7 @@ void dso__set_module_info(struct dso *dso, struct kmod_path *m,
  *
  * TODO
 */
+bool dso__data_is_open(struct dso *dso, enum dso_binary_type type);
 bool dso__data_get_fd(struct dso *dso, struct machine *machine, int *fd)
 	__cond_acquires(true, &dso__data_open_lock);
 void dso__data_put_fd(struct dso *dso) __releases(&dso__data_open_lock);
-- 
2.56.1.987.g2ec0ab4260-goog

