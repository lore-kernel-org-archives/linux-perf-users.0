Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796888973;
	b=PXi0QoJtMqEz2dWwVGF5Eqy/OUSBfiouqORgTVt+9PDuwPR7X7bF0hq8Kj2/7wL8EJU5
	 PIeVR9R+T5r9uVDe6A8QMdDRqWN3SDcNeYWnll4u2gcIYhBI3P0ZjttCVcxYX1sq30uzj
	 PbJndOMuqNU3nijZw8GpiSpQFXpMnhQtDya3PQMN3foz1D9++OphJcRMTYO1+5sLi1I0v
	 r2sQtHdJxEQRfeMAuWAGg1MulICAOb5d4ZH58JB5wodZ9Ha8L/I3uddWxRp89v/Y+1d7B
	 l+qh7nJW/pnsqZLZLasyFgbGCqePl8plS0ZGstsyE0gBdpeK44qwBPqYz/JOaYn38mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796888973;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=bG9f23/zMTFpMKNdZhEtYrocC5IX12+q/EO37bX5N9U=;
	b=TPZepJ/UsVimskBzHOsLjdh4SpImRR1cUwOVApSuun8LIUxyo4aSY6oHZ+SOHx5HjbxM
	 2zz+ZVu/P7WoJJEgY12OzINzb7hI+Zu7/kBXBwHE351wTkAwjia79figQT5qzInjpIfEh
	 ++QVn6Sb7S7LsrEtDmyX9IFB6krZ5CoaI9tp2SopyAW/zKaJX0IVKx4dBqKXry2dceVJS
	 QdMwpNl9aT33IvHp3BemG9l9DDhw5k49w3IdNLALC/xwuezsUJSrrRWYGsBwUDgIEk9er
	 PYVWnUgR1kojK6zuerfYtnQ40FLFuFMorK25DuGVFbhUhyPUrPvkXZHlKnIYfI68Xag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EsoY3X6M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B359260A2611;
	Thu, 10 Dec 2026 07:49:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EsoY3X6M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A2321F00A1A;
	Thu, 10 Dec 2026 07:49:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796888973;
	bh=bG9f23/zMTFpMKNdZhEtYrocC5IX12+q/EO37bX5N9U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EsoY3X6MKEjS+YNi7c2Ua7Afv5lC4SBYbUvr0YAzbuu1xynBBZp8bILO+AruJBHsa
	 8ZNhHQSoXrN1v1xwvWb55XR4X62cAv031wjWzLTPtfgX9VpYpS0YlC3+O0I1/tnsVK
	 HzJ/tmiIwqNiCQn2JUKzkMdN4ycbfzVdxloK+JNyQ+7QmHx9kJOC0oFtBPa85aDiFU
	 J/eYGNNjwAaZN19LZWnXYhNaLz1MbvtEsZA3VKI7zskYOkFWJo4CfkX8kzKtOBWCzN
	 6865LU/bCTSG4B+1PgGD1HalsG4AE1RB5izMvU3Xhz8JFhNsacQZaCPWFXdRXK+l/z
	 PaYFjk5hpj5nQ==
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
Subject: [PATCH v2 09/26] perf dso: Add dso__data_is_open() helper
Date: Wed,  9 Dec 2026 23:49:09 -0800
Message-ID: <20261210074926.84472-10-namhyung@kernel.org>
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

Add dso__data_is_open() helper taking enum dso_binary_type and use it
in tests/dso-data.c instead of checking dso__data(dso)->fd directly.
This prepares for supporting per-binary-type data caches and file
descriptors.

Signed-off-by: Namhyung Kim <namhyung@kernel.org>
Tested-by: Alireza Haghdoost <haghdoost@uber.com>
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
index cd9125a9b1cf444c..9b826f199e268322 100644
--- a/tools/perf/util/dso.c
+++ b/tools/perf/util/dso.c
@@ -1008,6 +1008,17 @@ static void try_to_open_dso(struct dso *dso, struct machine *machine)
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
index 665a216a0826e1a1..8dc8d05c0ef86ea5 100644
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

