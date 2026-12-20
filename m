Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797747415;
	b=nr6eN/U5iGaL8g3X7kWHkwnOkQ00Xho/BEg0YBBHZ6Li0Q8VojWfCiwALAAJPoi6+as8
	 oSHYyr08Xou2lPEFsshn0jUFcUoPD5JbjCVUTTfJ5gkdi4DofKQvlpUaSMVVZNTWWwDOE
	 ziyRWKc8B3E3yxUCcHpTSpIriFBDQvEfup60JMzMZcxdVmDAaB1arcy126+DHnSnec/QB
	 E0INSL+ytwrzRjEpAEJTrVHUnUtbfIEYGDzCxiDTXdnqffCzTZ6NJgjUPKW9VnyXm9uWk
	 SWDvx404ImHK4fPRUvcDddyB1q8jb/F4h7iQLEMYsozp6roArFeCPdWUamcxmiwdcAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797747415;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DEDn3vwh5hvjjvMGgkO0SyjJr53XY5zuNW3zgPmcMqE=;
	b=APM0QetBTtfF/847AwxSoeFhg4WYJJMEWQ5uHPExpW0fr0n4Xq/cCQKmX534Rb0q8kgy
	 Xpx1ITtWsYvwBLoukkanVIvoxpYS9qB2Y5N1ihL3+5GiTQ/yXTcOUwyyM2m3OXhGu8Ybs
	 WPPSgUTnfjZ4YZhFwuc6j+5/B7EiBxgO4zSVpT+ME15ufqciZUtiHjcqaJwOaaC5RQRtg
	 FBHHQXa1rZ9kJKCB4TC8qufasVvRV8BIZ4n0GrxFJtfLT1eXFHLxi6YeAldXU6A4HL52+
	 Qz2Z5fyCLaIZu3uysDMpZeB+wXJVpqRe5AzqqhWIDQS+ywXSstkBJgv3c7n0B88ZWXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QwGbOZqF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA3A0606A32F
	for <linux-hwmon@vger.kernel.org>; Sun, 20 Dec 2026 06:16:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QwGbOZqF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A0161F000DA;
	Sun, 20 Dec 2026 06:16:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797747415;
	bh=DEDn3vwh5hvjjvMGgkO0SyjJr53XY5zuNW3zgPmcMqE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QwGbOZqFzuIfK4yxBSzmsckNnGGuB1/tz7iVgyAQywkvzVb4U0/6quQnFoJk2zW9L
	 /M/atKwReSpNhsxEPfwWBPLWm/TYMzXj6OHs/CdMuI5qnXlSPEVYTidbbmq3fqcAay
	 CZnUSNUgC9DzsLA5XtMkix7REnQVtVyN0fxrLHcEqD53lc68zCpmwmSWmYwfnVrQPy
	 8RN9uYJfike66P39373AloND7PiFGns7FCfCm0eSMk0rgh0h7y5emIq99MHZ+QcIOb
	 Sd+u7SR/iDXW+V2UFqBc9lF5A8rwHVf6DTX09xza8ldzPBmrEgfgKvMtchXapavCDT
	 rpG0iTSfko0Qw==
Message-ID: <sashiko-outbox-280125@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 0/6] hwmon: (ds1621) convert to hwmon info API and
 add DT support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Miao Tianzhong" <3514767322@qq.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261220-ds1621-v1-v5-0-fedbd9ed7771@qq.com>
References: <20261220-ds1621-v1-v5-0-fedbd9ed7771@qq.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sun, 20 Dec 2026 06:16:55 +0000

Sashiko has reviewed this 6-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220-ds1621-v1-=
v5-0-fedbd9ed7771@qq.com
