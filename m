Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797282046;
	b=Fx5VEOwoqBJhPTTSh0AzRiH0yfpjVk8W9Ahf4/x1xNvsCVp9CksgfK1IaHfySOlGowcW
	 YP4/wOP9VG7GyZDK8O+vVnbjMBq1UgqWX8/DDRQuEuiiu+ZjZSo+OmNjoAa28VqLQOL52
	 xqpiq2q2PVMMF2gbFB9Z07R9AYcbzPmAmA3RZWKVpV28iovixsCvQ9mWJOy5WyQ6dmVQs
	 N/eEB4ZWsZPiAWRUSzSbn6sUX2xP9qlwrprDhYskV7oCTJ4yHSDBOGWO1TmBlBF0UGNnB
	 FOZGYTJyVPeXCahMJnBKIOGMbWxq46JOVVWtzq53WsXqW2xsg5mX23LQ59PdSTtLXRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797282046;
	h=Received:From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=uwdLuY0a4XcrAfEJBRKuZdKmGW1x/cWXgOdDtu8fTho=;
	b=KUpXIe9U50EtMRRvXakXVz0ahmoPxjArnIUJtWIhchlXmglrHA7CMfL27hCxoeNLeupR
	 cK7gdAXkeMi7dsXrt2mD1GJ6EG/L/o2pAO3dwKDnZo96KAFq7Fy8JJ4dNNlI2K4uTLuzg
	 y2P48I3ecp0YNuBTPh6Zs/duWGk+QXRz1yOt3MY9T+RBSoSN6oZnmChHmSkHxvbs4XwMe
	 b1QBwsW9U+AsAIF1e09/nnaTCSCGbE/QLea4tCXbOTBhDHBlWvC9ooycz7eMSh832KMbp
	 2Yn4ssmZmFl5vvmiDZIbl3vXUxDiP50GdDYJPryIDZebSbwDa9u9Z7lCz2n7w/eq0yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10A20606A31D;
	Mon, 14 Dec 2026 21:00:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 77D431F00936;
	Mon, 14 Dec 2026 21:00:42 +0000 (UTC)
From: Claudiu Beznea <claudiu.beznea@tuxon.dev>
To: linux@roeck-us.net, robh@kernel.org, krzk+dt@kernel.org, 
 conor+dt@kernel.org, corbet@lwn.net, skhan@linuxfoundation.org, 
 rdunlap@infradead.org, nicolas.ferre@microchip.com, 
 linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, 
 Robert Marko <robert.marko@sartura.hr>
Cc: luka.perkov@sartura.hr
In-Reply-To: <20261111161619.232141-1-robert.marko@sartura.hr>
References: <20261111161619.232141-1-robert.marko@sartura.hr>
Subject: Re: (subset) [PATCH v3 1/4] dt-bindings: hwmon: fan-common: reject
 zero pulses per revolution
Message-Id: <179728204221.893413.4324310731118310056.b4-ty@tuxon.dev>
Date: Mon, 14 Dec 2026 23:00:42 +0200
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.13.0


On Wed, 11 Nov 2026 17:12:45 +0100, Robert Marko wrote:
> A fan sensor cannot produce zero tachometer pulses per revolution.
> Add a minimum of one to the shared fan schema so every user rejects
> this invalid value.

Applied, thanks!

[4/4] arm64: dts: microchip: lan969x: add fan controller
      https://git.kernel.org/at91/c/f1ac0d69c4a25dbe4eac162d6114faa5b620fe7f

Best regards,
-- 
Claudiu Beznea <claudiu.beznea@tuxon.dev>

