Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795893450;
	b=HXv1x+6gzPWYFRhMK8ZtWi0ERB8RJHIaMZGG9ynsdE0AYDeL7wI11cXqZy3i+iVPnawJ
	 imMyejPJ5TOka7xS4V9scsw5bWmVmhB9o6pi8P544F6z8nSNqxkhaL6/jL1LOyTnAW3Ni
	 SORQGyHQTJfsPrOqWEjsckQBtUIZpwY9kYR4UNiyk1gT/V/0HyC9i9YKRWjA6gsPwaSUr
	 /5/6YlZONnTduX+1dnwtMaIKDQ/A3a2LEnt4tB0Jy4G7V4wCJe6vPyKNgEQ6SI8jLwNKR
	 eE7YbZlMAc8nGrfK8/TNaCGVq0agGIMx82vWrXd8m9y+I0P+FpeOYdAkhKSthzR9QQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795893450;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=pAy6qkv3WhjPaOfA0C2cxTVwuGtOIAIWPW0+j7QS13Y=;
	b=zAZGDL+FpBmSpfH3UPZ55wBU9+cgjZ9mYATeK9jXEqjCe1GyGhVLBSS0zgfKQndeqLY7
	 3HQy+cAK3dy2ZejxD7QkYdjVy5RVzlM4ev1+45byXN95qwUd0JdxMaEyQGToOM9s+Ji7z
	 RYARV6qc9BK2wEagN/2mRA28zdE9T+YGdWC81mjwpv/trhdEi0GCw4UmLLv3WBc+tshOV
	 CoUmgjI6VC4lP/rNeXcGQ+oI8Wcv81/Tx0N7/nqJKHT8DW2sDsSOpX9/XPSXjUpnBebZC
	 Yt2U4UpaKao8M1J7oWG7I1E3yQMWcMY1Nousn+UVKKLeQ8XuvkPv/QIW1cePSydIpEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XokgVaTH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9CDB606A32C
	for <linux-hwmon@vger.kernel.org>; Sat, 28 Nov 2026 19:17:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XokgVaTH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5461E1F000C1;
	Sat, 28 Nov 2026 19:17:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795893450;
	bh=pAy6qkv3WhjPaOfA0C2cxTVwuGtOIAIWPW0+j7QS13Y=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=XokgVaTH8dJl+Cl+dnTm7IpEVuj07h6Skpl/xVuWdZLjaeM6o2wliYdCq0wNDEktc
	 Hlb0FZCRZOc4rlwO+gbmWE97NN7DCDtoPJTVU+bQobk0MQizn8Z/81OZymurrfYdlb
	 jP4wAMY/sIemrgMazWKkcZQScL8He/VL7+pmm1YlafbyKaRiXzdjDSQyGUSytG/d5A
	 G4vjXfz2sPJRvPmJWbGWLPT3E4CaFDaTTHmGXCK/kBPgOn/nDvvTnFZ9QxIT2FKTjf
	 4o1zNjeGegWKLJQ1DX6jLztveYKBGWxLjeBsPTsjT6vYqVWp4LvPZkVMiBEXXUxOoy
	 GjG8FdEiPRuKg==
Message-ID: <sashiko-outbox-238989@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v2 1/3] hwmon: (asus-ec-sensors) propagate EC read
 and selector errors
Reply-To: sashiko-reviews@lists.linux.dev
To: "John den Heijer" <jdenheijer74@gmail.com>, linux-hwmon@vger.kernel.org
In-Reply-To: <20261128191225.2990-2-jdenheijer74@gmail.com>
References: <20261128191225.2990-1-jdenheijer74@gmail.com>
 <20261128191225.2990-2-jdenheijer74@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 28 Nov 2026 19:17:29 +0000
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] hwmon: (asus-ec-sensors) missing Fixes trailers for
  asus_ec_block_read() fix
--

commit 4b3195eecd2db5d08bb4ef745641f9f72b1d17b5
Author: John den Heijer <jdenheijer74@gmail.com>

> hwmon: (asus-ec-sensors) propagate EC read and selector errors
>
> On an EC or selector failure, asus_ec_block_read() can continue with a
> partial buffer. A successful final bank restore then reports success,
> so update_ec_sensors() publishes stale bytes.
>
> Propagate the first error. Attempt selector restoration in its bank,
> then restore the original bank. A failed restore also rejects the
> update. This changes the failure path for all supported boards.
>
> Signed-off-by: John den Heijer <jdenheijer74@gmail.com>

[Severity: Low]
This fixes unpropagated EC bank switch and register read errors from the
initial driver commit, as well as the selector read, write, and restore
error handling added later.  Should the commit message include:

  Fixes: d0ddfd241e57 ("hwmon: (asus-ec-sensors) add driver for ASUS EC")
  Fixes: daa4896813b2 ("hwmon: (asus-ec-sensors) add fan extension card fan=
s for MAXIMUS IX EXTREME")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261128191225.2990=
-1-jdenheijer74@gmail.com?part=3D1
