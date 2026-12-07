Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796628454;
	b=PMhWkK267IB2Fn+PdRYQ3rXkQgREAjvRr6iW3BJg6UGy6Mk+P4q/kf7S3+DTCgOBVKsJ
	 sqD/bymLgrcezODzC+hFepRgP9lG5cPZ9hCUq0V5wUasbRLZ6vKW169zdmx+uVx+6nggx
	 1l2ia9R9vElZgh3erR89vn+2cWCzu0R7XpxvIDQiTSxehvdY75wqK8+sDlGPLRKV+yUzg
	 kFjc6d76qZNBvqb+daaIHsAMiXdeAOoILaJq99jGek5tNXVqdaLubCMqFW4Z27PWe1xXD
	 xnV+I1Pv1N848imD3K90/u8S3hmnYBQD5QhI1kCKgpkR4P/c4Oa0mSMgNUrC7KFgPwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796628454;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=r86iMJzN8MQLkfkse0kuNJnIB5thoqZjDV6m0Z77d+A=;
	b=mnLeveNxqVUThipGNZqe6Uu9K9LfNGBY1bK+3ECAOc5fvslusNDo1dMATbGh44eFz3vD
	 CZe0zfN2QHIKPtJ+3HQ3lS3w9M95vXYH+woxpy7SeSyMxxkvpsvJ5++4MkElHZwsYWIvH
	 KNfw8tfk8kuc5S4z4JDtHtAkrOZCsBq9aza/QthhyICLQ4MVhi1mp8C0iR8TxP6nb/4RI
	 yOeEHGP9p+7EabO03mJ+zIgddOnOa2u8SGWKVuwZPafQDhAt/51VJrES8wTa4TVrixSnG
	 lE4JUOuD5jKUna0cDQbM0D4M4muuMR4T1064fLEDrg+02Vkvby9k0AqTNlh/TiQHC0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U5LgRot4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 942DF606A31F;
	Mon,  7 Dec 2026 07:27:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U5LgRot4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4FF3C1F00A07;
	Mon,  7 Dec 2026 07:27:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796628454;
	bh=r86iMJzN8MQLkfkse0kuNJnIB5thoqZjDV6m0Z77d+A=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=U5LgRot41faiVuUrz3OcIEcayxeRQAnQHRhlLmryCYfqT8QryS5GX9WJ8JdnF5vT0
	 mWpX8h6ixQxtbHJtQNXPsV5wL22seEi3xq3t4pkQWHkMvcwcNEz+fNzl/45DBgjl0/
	 fVYgOihBLf0bhGTrtaWPpwMMACvcjpJm7OGv1iP9E7V+69LMZcpimrlG8CK8o+A1CU
	 OufxqF+dsI4NWwVRWKRNNB3yMf9Bq70O7IJhlj0FA6zgqyHmCdzKcRDvtc714HlSHA
	 BTKzFAtJP2cjc1gTMSb5kFdET+yb/JQvLLgqiQuPnV+319q7xZ5BK/e/HJmz59koBH
	 0TePg3WVrS9Ig==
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
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 3/9] dt-bindings: arm: pmu: add Phytium FTC310 and
 FTC664
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Harry Bit <idleassetsd@gmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Arnd Bergmann <arnd@arndb.de>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Linus Walleij <linusw@kernel.org>, Drew Fustini <fustini@kernel.org>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-perf-users@vger.kernel.org, 
 soc@lists.linux.dev, linux-kernel@vger.kernel.org, 
 Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261204005905.29740-4-idleassetsd@gmail.com>
References: <20261204005905.29740-1-idleassetsd@gmail.com>
 <20261204005905.29740-4-idleassetsd@gmail.com>
Date: Mon, 07 Dec 2026 08:27:30 +0100
Message-Id: <179662845045.586375.9996628169801445567.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-04 08:58 +0800, Harry Bit wrote:
> Document the PMU compatible strings for Phytium FTC310 and FTC664 ARMv8
> cores integrated in PE220x SoCs.
> 
> Based on original work by Chen Baozi <chenbaozi@phytium.com.cn>.
> 
> Signed-off-by: Harry Bit <idleassetsd@gmail.com>
> ---
>  Documentation/devicetree/bindings/arm/pmu.yaml | 2 ++
>  1 file changed, 2 insertions(+)

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
