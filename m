Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796937732;
	b=MPVFmn3+GmhCZHBUnPfoGYvq0HAwfAaEr1x10xEA5sl4pmfcETY30anqRQDX2ZEf2Kko
	 YBvfyDip/OYWnSqt+ZZaqYaJuBLT3PuAQjeL15ALnNX08Fq956rld259+uZi6aTZ9/TkH
	 Jr3E8gIkJq/hVO0sl4E7286vRrW58Rb249Bgucv/ChgtEezouErlkn7cARTbNXic2C/+h
	 QDWU+gbkNUaSX6FFwOMAUrJf9om/StbkHp5YZwHobYiY4dAhXcbAWFhGFr1dos6+oG8qv
	 tK3AE1TYUiyAdma76VX6CkX9tcvuV7S6v1ndA+cqybmJzFD56fq3o+Kjaoz9XQ03emw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937732;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=c3OHiVAHoBTgWK1zQSJI/N05QtYgDTAHCbsIB0vslek=;
	b=uFkqoB0ViXbAxp2GTHidovO1jEgPRInHWxugYLJCHRC6lXmuWumZrRlWdDmG9AQMfPB5
	 d7VWRex2KB5HxjqyocmKMtIlSwAt+H3e198Q8WVq2NXPmgZrogoKMc/qcvVEKy0Mrdiqm
	 M85nIPksge48A6JQdLcy+dXfYtVO9pN8PSw+H/dDd4CoSPAEUw5yl/V89HeJoyhmI2yqT
	 dNZz4PkmDgvjnOveYbuwXpaPNRFmBgNun+GOCnupbePki/YMxcn+UUEDhO4sW9QMzIxkF
	 6z/KiBniOxGa91WIhQIFanf1his5k/0fEXswgUPyIZvhWdSCtV23EvQo+n933GBUVOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MM3Tyx7A;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69FA7606A31D;
	Thu, 10 Dec 2026 21:22:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MM3Tyx7A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A930A1F0092B;
	Thu, 10 Dec 2026 21:22:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796937732;
	bh=c3OHiVAHoBTgWK1zQSJI/N05QtYgDTAHCbsIB0vslek=;
	h=From:To:Cc:Subject:Date;
	b=MM3Tyx7AyoWwZ2GBwjzq4EXC/s+LB0D7MDYwI1O/wltAot6BijUYyvzoGzspzZ24C
	 llrD66Uc1CBAZExEO9LXXZsegGC1N7lNGT7iz6IQpi//RR65yXhkZKgzcTSUjHBhnM
	 70EtEy7+NpbNDqep94XK/XDXgP/od0d8D2lqi+xJXeDGSHPvd7kLwSg+1V1JdwTCDY
	 KeV8nVcIQhFeg++IL7JLI3HUN8ZF1JfuKp09WLtZ/VUmjHTIgnWR3jyvoDQ81Vvq27
	 EKXp4o858+laq7rJ7kjlTFBWasdzUyVtVkqr8JiQDrXEvfHffdOvrEnKPl+M8srQHE
	 MRmllhsH+OYIw==
From: Arnaldo Carvalho de Melo <acme@kernel.org>
To: Namhyung Kim <namhyung@kernel.org>
Cc: Ingo Molnar <mingo@kernel.org>,
	Thomas Gleixner <tglx@linutronix.de>,
	James Clark <james.clark@linaro.org>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	Clark Williams <williams@redhat.com>,
	linux-kernel@vger.kernel.org,
	linux-perf-users@vger.kernel.org,
	Arnaldo Carvalho de Melo <acme@redhat.com>
Subject: [PATCH v1 1/1] perf doc: Only warn about missing man page tools when installing
Date: Thu, 10 Dec 2026 18:22:06 -0300
Message-ID: <20261210212206.41116-1-acme@kernel.org>
X-Mailer: git-send-email 2.56.1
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

From: Arnaldo Carvalho de Melo <acme@redhat.com>

try-install-man expands $(DO_INSTALL_MAN) in its prerequisite list, and
the "Please install asciidoc xmlto" warning is that expansion, so every
make that reads Documentation/Makefile prints it, 'make clean' included.
Twice, since the included doc.dep makes make re-execute itself.

Move the warning to a recipe, so it's only printed when try-install-man
is actually built.

Fixes: 31f6be65e08d2cbb ("tools/perf: Fix double/triple-build of the feature detection logic during 'make install' et al")
Cc: Ingo Molnar <mingo@kernel.org>
Signed-off-by: Arnaldo Carvalho de Melo <acme@redhat.com>
---
 tools/perf/Documentation/Makefile | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/tools/perf/Documentation/Makefile b/tools/perf/Documentation/Makefile
index 4407b106d9772b32..58eec097324287fd 100644
--- a/tools/perf/Documentation/Makefile
+++ b/tools/perf/Documentation/Makefile
@@ -202,13 +202,19 @@ do-install-man: man
 install-man: check-man-tools man do-install-man
 
 ifdef missing_tools
-  DO_INSTALL_MAN = $(warning Please install $(missing_tools) to have the man pages installed)
+  DO_INSTALL_MAN = warn-missing-man-tools
 else
   DO_INSTALL_MAN = do-install-man
 endif
 
 try-install-man: $(DO_INSTALL_MAN)
 
+# A recipe, not an expanded prerequisite, so that a build that does not
+# install the man pages, 'make clean' included, doesn't print this.
+.PHONY: warn-missing-man-tools
+warn-missing-man-tools:
+	$(warning Please install $(missing_tools) to have the man pages installed)
+
 install-info: info
 	$(call QUIET_INSTALL, Documentation-info) \
 		$(INSTALL) -d -m 755 $(DESTDIR)$(infodir); \
-- 
2.56.0

