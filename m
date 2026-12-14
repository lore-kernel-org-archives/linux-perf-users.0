Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.21.254.221
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797254146;
	b=XUlgSYkZWfy5gRGu6ahXF1eb/eCKVyiT46cTOmAmIwWEsrDAvMvogVXWt9jzTzKnLDKp
	 IjB7vgb0uqyFUgzCTShfqdiFFFUu4Vic6HCpbrHuaV7p3li1zL313dFKJeXFcTlncKpNE
	 UHyQFGkpTMEMbL7nPtMuzWxSEgNYzYbrYUlVagZ1UFPC6+1AkE8pMcCf8LTcAsIcI5LrL
	 YrmSK9plNqq9nip+JF7KgjkeKABPwjGgtZrsAhLyrIIEitMi6ItlV9xbRmc3sslqkPVhD
	 BT3el74iWN8VAN0gtThKWjExtxaz0JMLGGXH33X1i75HKBGym7YJbsvvIVDlhT5k9CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797254146;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=yBluwStPXKtcutlTfNYv4Ihktb7MYTiXHQckiiqPFiA=;
	b=De7h2TC8/ZbTggoLMgOYxGhsL3HO3d2VjvxJX1gYOcKCSYbcNpSnFnlF1kcha7LOHxeB
	 fDh6cPFufACh+85jClCWzw9qvbohtZYFzatpnvQekg2KAMpild0lCYe9PjGQt4TFXe71K
	 xjN3Ul2jvsj9stv1DWwRiWp138T9MS+LPQf+e1GaIA6InDnQiVXs1+CCqMy8ifrcBwErN
	 Kdq5GDCFYB8H2gl+sSqYP9FCW6kDrb6sd+I9Y3730ZtUX393yhoitw95FpPhUL9Q4CGri
	 1nqqwhHpUJ+UkxJScFTZYaHDWOLPSl7pnCNn1YtzPffKFGzJcA3QBdIzpsIyYoD7Srg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=firstfloor.org;
	spf=pass smtp.mailfrom=firstfloor.org;
	dkim=pass header.d=firstfloor.org header.i=@firstfloor.org header.a=rsa-sha256 header.s=mail header.b=SwivOzI3;
	arc=none smtp.remote-ip=65.21.254.221
Received: from one.firstfloor.org (one.firstfloor.org [65.21.254.221])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D73B606A31D
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 13:15:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D73B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=firstfloor.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=firstfloor.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=firstfloor.org header.i=@firstfloor.org header.a=rsa-sha256 header.s=mail header.b=SwivOzI3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=firstfloor.org;
	s=mail; t=1797254137;
	bh=HkIkJQv/QlQnDp0kExmm78v10KfSlbu+Zqv5bmndRec=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=SwivOzI3ZmzqxaYiKq2yFHIaJGsA/7rGThoS/4Ml9zvrZSkLcRQMQ4VJ9SJLEZ0I/
	 uzZnjF7z2g6bTUbAboPXnod6nixcEx3yMw4B9KeU0N6ASpd31L5YJ4fjwsxVP2Nson
	 IsPFKOJJK6hqZwBgsI9QjTbb+XmQrCwNGKU2/Q1M=
Received: by one.firstfloor.org (Postfix, from userid 503)
	id 340165E854; Mon, 14 Dec 2026 14:15:37 +0100 (CET)
Date: Mon, 14 Dec 2026 05:15:37 -0800
From: Andi Kleen <andi@firstfloor.org>
To: Namhyung Kim <namhyung@kernel.org>
Cc: Andi Kleen <ak@linux.intel.com>, acme@kernel.org,
	linux-perf-users@vger.kernel.org, Andi Kleen <ak@kernel.org>
Subject: Re: [PATCH v1] perf record: Don't request a callchain for user-only
 LBR call graphs
Message-ID: <ax_r-ZcIF4QE6ANh@firstfloor.org>
References: <20261211045449.2690082-1-ak@linux.intel.com>
 <axzGOgABGIPfk1-H@google.com>
 <085c7198f7ca632b49f853cebf43a1c2@firstfloor.org>
 <ax8TlZAjO-c7XyGK@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ax8TlZAjO-c7XyGK@google.com>

On Sun, Dec 13, 2026 at 01:52:21PM -0800, Namhyung Kim wrote:
> > Also I don't think there is any other case when the callchain is
> > set but ignored, so I cannot think of a good reason to have such a
> > flag.
> > 
> > Also a lot of the logic would be still needed anyways.
> 
> I thought we want to stitch LBR and callchains.


thats a different mode. this is just about using lbr callstack
mode where the user lbr replaces the user callstack.

but yes with stitching the new flag would make sense. i guess
i can add it there. but thats a different patch.

-andi
