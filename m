Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797891608;
	b=xuKbMEptbEDeeq1NMsN0e53lQSzSPudHzG1p7pCWfp2yF9YwNXVZrn4bM2nv9PiDmdiH
	 vgezKoyxdnGeZoB/D5TCXCZmiMAEQap3Jo3C5L3bGhqR+d/g35kXkkAMARZKnth1xxFcP
	 llgHf8yXAzLUBT0OvrJwdbXJO0W98vFTj4vT+MO6TER1aZSEBOJc/9AW0DP2Ms3BnBdL0
	 +XMUK0Ux1m09eQ7+vRAFi+NWfmzbDrAMOT3BHQ5bxMXU/pv9KatPTSHqiQf2BGcjPapp0
	 KjKuBcKcyCe6PjrF6kaCETZratr0tuQtxFbLDiU8bWPg37hbbcDE6YlafmBdNlvBovA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797891608;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=daAhIA0egv5kka04ASxElcYBBLblphHK9iDapO7//kE=;
	b=TSk3MuUCjTKVgGgjqifDBaZpouRdaJL6A+yv0pfaC2f+6fKLLWRYulcBorRvkCFHyVpk
	 TMpZmEZaqscOg9MEPheitTrQ2qyAX6FUqZ6IBdJ6fwB+7T8tmCcJd9QwJHSb0MsKDS8qy
	 yHgQNItEBeIIy+VlhyVZXhGx3GNzYGbb93x6dlAlly8wrxMEre26MqUmqGI9n9elMTGqC
	 jO91e1tvKJPE6MBLw2V2eclckNEzMlCIeZdrFNB7eny4dNhMNXrYjPPzf+9BSPebE8HXu
	 /gOJApYdv+0fn6z7jvdwr9STVmi5NCs+mqOWj8Dg4jD0CgrXFw1kUzS1MTKxBs97GAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="nFIx1WQ/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F40E606A31A
	for <linux-hwmon@vger.kernel.org>; Mon, 21 Dec 2026 22:20:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nFIx1WQ/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD8631F000D9;
	Mon, 21 Dec 2026 22:20:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797891607;
	bh=daAhIA0egv5kka04ASxElcYBBLblphHK9iDapO7//kE=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=nFIx1WQ/Usr2iw+GeiOyv20YgsaGFIvFrYd0q98Z4qYp2TrT5y4yz+Co5VE+pI/6y
	 F/6VK4XckiL6gDtbGq7+OryndMTgj1I+4dOjdkiWPap0TMzpoJSswYlNrkUq2IV6w/
	 Z+sfUFQH+AKa5fV5Xvvw779ZePaE4gVGYCHqqyhocxEKpSsr7LGUQxqYZN/+i6W2mY
	 IvghKAS5ekcLCGXkhX8n6hUZvoSBcia6Z9ZWGAoY6GIhsMQsNzQ8cSboOxwml/pjxm
	 0oB1yc2C7Ep7V08QNHjoMbRqlvgRWxmwjW0FJe5Qwh2xY5yvtKaKLocdvs/VAublwN
	 GANRiDj8mwrVQ==
Message-ID: <sashiko-outbox-283394@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 0/2] Add Bitland EC driver for Lenovo ThinkBook 16p
 Gen 2
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?THVpcyBGZWxpcGUgRG9tw61uZ3VleiBWZWdh?= <ldominguezvega@gmail.com>, linux-hwmon@vger.kernel.org
In-Reply-To: <cover.1797890969.git.ldominguezvega@gmail.com>
References: <cover.1797215076.git.ldominguezvega@gmail.com>
 <cover.1797890969.git.ldominguezvega@gmail.com>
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
Date: Mon, 21 Dec 2026 22:20:07 +0000

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797890969.gi=
t.ldominguezvega@gmail.com
