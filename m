Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796348963;
	b=F33OfSW4lQI3phTYlb0jvfuyk/tQoMWVvxA/YyhZ04G/A1NXIWtc64kqngrWazlzxifa
	 E+tuCWBuk9xQsAIkTNw7L4WwR+S6qp4b2Nrgekyem3HkOqi88jz2z/ooCODB1jXiElOll
	 Cc7x8V1Yl2GFQn9evzuTiDj9ouYY39ds6vXGqbQp2mKV4EWt1GxvRiKFp1jWDzGU7YrCy
	 c5CuH6Wia/Tm+hf84G5QwVdqzGhII6J44ej2fkmMyWYQmDq2XZBvL4tHDQ/227iezfBqJ
	 eOyGEbkcfX3Q5ZftDxpnfMZZUhJIhYgrUA4KZkCFSFD1Knp7t1FDl+2PdB80lQte7YQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796348963;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=uOtH+QsJg2s+vOFPVtC+XXOVkiYp+618FYCxIFht01I=;
	b=K7bkUNO5Hm9WPQaLrXRZI1keTU/IdowMdIfyfdT3+mePqJDj3Boqm3+930YOYgZ8zMr3
	 88VyLHdp3/vZago+I2/xvCgN1PmMUqS0ctXHHPg2367bjD+bDHZOaWUJjKe+LA4VQZiiO
	 NatwKVAbd2EuastT32YbOLZRv4hPkyFM58O13rU7W1MY1gZ+BCklqn54Sej53hVqBXo2S
	 Y9TVhvyJcQRwn2cLncXWOjaOpdDZy3DrckfUkHbwZvu7o45dmPoHg4xPMKGDN1ewGFjaf
	 hS2GCKlRoTfBX3EaU+FFhbW251l0wUyl0NmZ2Li2vhjuNt+geeXPABITnpvF/5MMf6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TNT3gKc3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 742A7606A332
	for <linux-perf-users@vger.kernel.org>; Fri,  4 Dec 2026 01:49:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TNT3gKc3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 034EA1F00897;
	Fri,  4 Dec 2026 01:49:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796348963;
	bh=uOtH+QsJg2s+vOFPVtC+XXOVkiYp+618FYCxIFht01I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TNT3gKc3XaLgFvJ1aGzMlKgs4QpO8QIw6FEl9viFRhkY6SVNmHTFvVH92v14a2OQi
	 BlKXTbaPrrDUCJkUocs6WAgpA02pjKVhUel3l40Fe3i1tvjC6aenyrg3z704mxWxUx
	 SrOvUJiE48/DaqBQpYhnFuWdcK3p5wqAD8kqeFAwfsiJm6jfx3WCkJN00qTQjbto5+
	 eplUBsAWJqs/zj/e+jKZg79o8kJoB/ldPbMUroSsXiXqxWBgf+xxIlNd+TlrTi3eY+
	 TcipeY/CQvPVtMKS1DKNirTAohCiNk5ooonVZSGQm5xpmSRUhI91/evQTzALcKj9YO
	 cXon6SDq4IZkw==
Message-ID: <sashiko-outbox-248915@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 00/11] perf pmu: Layered sysfs-style PMU event and
 metric directories
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261204011029.1946921-1-irogers@google.com>
References: <20261204011029.1946921-1-irogers@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 01:49:22 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 11-patch series:

- Patch 9: no issues found.
- Patch 1 ("perf pmu: Generalize pmu_alias_info_file() and lazy..."): 3
  potential issues (1 Medium, 2 Low)
- Patch 2 ("perf pmu: Add metric and metricgroup storage on stru..."): 3
  potential issues (3 Medium)
- Patch 3 ("perf pmu-layer: Introduce stateless struct pmu_layer..."): 5
  potential issues (5 Medium)
- Patch 4 ("perf pmu-layer: Add openat-based directory layer wit..."):
  14 potential issues (3 Medium, 11 Low)
- Patch 5 ("perf config: Add pmu-events.dir configuration option"): 4
  potential issues (3 Medium, 1 Low)
- Patch 6 ("perf pmu: Switch alias resolution and enumeration to..."): 4
  potential issues (3 Medium, 1 Low)
- Patch 7 ("perf metricgroup: Route metric and metricgroup looku..."): 9
  potential issues (6 Medium, 3 Low)
- Patch 8 ("perf list, jevents: Add --export-dir and --output-di..."): 9
  potential issues (2 Medium, 7 Low)
- Patch 10 ("perf list: Add --export-cpuid to export compiled-in..."): 8
  potential issues (8 Low)
- Patch 11 ("perf tests: Add round-trip export, CPUID symlink, an..."):
  7 potential issues (5 Medium, 2 Low)

Detailed reviews have been sent as separate replies to patches 1-8, 10,
and 11.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204011029.1946=
921-1-irogers@google.com
