Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796597255;
	b=rGz94HPVEcZWRUaejK+w8PVVGQLagtsHGO5zy0fgIsKW2/DLN5Br/plQc9Q/DIsctOp1
	 1qpN3DmRTbHULN1ZeDrGG/s1wbAlYYMd4SxFzL7/cf8gq8JvzL8Ntoz65wFS2uaOFv9iG
	 UaU21SA0GuNHFpLS37DjR3SdvbLkn7F18ckjXmm4bPnEyFomiyqnezScwWo0dLLaT9YEb
	 9baytVwY7uQFoWZ4ujX42tOgciXXl6YgpBY3hVNp0AzXqD48KBzM0XRXsa/UDNa86hAWy
	 M71uw9Yd+MMW2AxtONyflNtblb7SzNhQxoWMEO5lrT+k652IlnzhGKDWjFxwg/M2AhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796597255;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=lV7GNfxFPyMb7VdY2mPzAUXD98H0XJDg1zPr23J1z6Q=;
	b=EvYbqPEPUWmAdOZkRfuxnjqe52CsexcvsSklQ6V5aSAngjhbRRnX7xxblUMhWscuB4n3
	 vNaRaKiD4wKNRk0N01dfeIW0vH0UHFgkOdKjzPaUclp05sWv65Jc9C9m3WcVkFwRoTidE
	 r54ztBiaNMtRQbNT3drjKxEoT+i5rHKGGO9YENItbsRciPy0SznE56sRT3khWYxx3Ye33
	 7XHkO3SeD+L5hJFl92MDlzRiOmkWMcSk/mJ65sikoCrmShdB9b1Zby4hEcBWXFRaijMca
	 GpzVuqPoZ79OdH89JgZaLBz5Xxvfk0f/pl71zD8gkYfvc1Kxhkyvb6PLB4tDGykuGpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DZhzrWPs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0128C606A336;
	Sun,  6 Dec 2026 22:47:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DZhzrWPs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7CE621F0093B;
	Sun,  6 Dec 2026 22:47:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796597254;
	bh=lV7GNfxFPyMb7VdY2mPzAUXD98H0XJDg1zPr23J1z6Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DZhzrWPsSiRAcmQEUU/YmqUjuLbJifm65IomRQdHq/wUgiaZixysKijfNgOn0OqDC
	 zUOWC+Gl1a6+JS/CxTWBgV0cmfBbdvCXJT+FeV8yW1c5Osg9VY6iMTDa+QVGyUW9e5
	 5jzcZudM83YvuwVMOGMZuE68owRCHKuyFFbvR40YrHuAUoSA95OYMcfh+UWWCzjO2s
	 ipx5fF+tXilSa0njCZ/goVOc5cTouxWt3sA2GV3S6LS+wG8HsYulreLK4Czp2dhHeH
	 RLasb4Rf8YhpQNGGEd16lOvd3fwEWljzMo1nltrspTE/5QcE04yEPQmGBNcb7cQeZR
	 1Snl87c9FuOmw==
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
Subject: [PATCH v1 04/21] perf dso: Make dso__data_file_size() static
Date: Sun,  6 Dec 2026 14:47:14 -0800
Message-ID: <20261206224731.3306351-5-namhyung@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
In-Reply-To: <20261206224731.3306351-1-namhyung@kernel.org>
References: <20261206224731.3306351-1-namhyung@kernel.org>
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
---
 tools/perf/util/dso.c | 2 +-
 tools/perf/util/dso.h | 1 -
 2 files changed, 1 insertion(+), 2 deletions(-)

diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
index 01de1c6511bdb2d0..102cd3456ed8815a 100644
--- a/tools/perf/util/dso.c
+++ b/tools/perf/util/dso.c
@@ -1357,7 +1357,7 @@ static int file_size(struct dso *dso, struct machine *machine)
 	return ret;
 }
 
-int dso__data_file_size(struct dso *dso, struct machine *machine)
+static int dso__data_file_size(struct dso *dso, struct machine *machine)
 {
 	if (dso__data(dso)->file_size)
 		return 0;
diff --git a/tools/perf/util/dso.h b/tools/perf/util/dso.h
index 9daf6b93ba786fac..ee39406a733d363f 100644
--- a/tools/perf/util/dso.h
+++ b/tools/perf/util/dso.h
@@ -942,7 +942,6 @@ bool dso__data_get_fd(struct dso *dso, struct machine *machine, int *fd)
 void dso__data_put_fd(struct dso *dso) __releases(&dso__data_open_lock);
 void dso__data_close(struct dso *dso) __must_not_hold(&dso__data_open_lock);
 
-int dso__data_file_size(struct dso *dso, struct machine *machine);
 off_t dso__data_size(struct dso *dso, struct machine *machine);
 ssize_t dso__data_read_offset(struct dso *dso, struct machine *machine,
 			      u64 offset, u8 *data, ssize_t size);
-- 
2.56.1.987.g2ec0ab4260-goog

