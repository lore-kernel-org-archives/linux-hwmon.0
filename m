Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795899557;
	b=Vhdz6dk6pXbRGDKNvAAQkGYs8syUdWvxwkYWaLIzEFQ7SKyX3Iehot5DIAAuDQMR2Acr
	 cUSOkFKRu995h3AZ5bA7hOPw6m37rLHbJm7WSitJnxC5vrI0L02mbgdsJZJRa9SzcLuvV
	 ln5xy3DOF7UqHkHEj0PTTpNjoIbfC+kh9HztFfSeYyTdZmbEA9cOucNBb0AQuvmKihmio
	 A5LmnR3wOkaV67xsAxMpZrrLjZChzY+m97YWTsnPoshvxjaRz8sVSc6A8KJHTOG9rd2AH
	 Hnib14G7gxiyYnRg/fTsUJStz/kHgVaBYc7FraEeDiqXWY5TlJdZ3QH9K6gRbTMzI3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795899557;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=RK5hEDlkYo9Wc7RnHtqxl27840NbcubmdHMwCOo4RrA=;
	b=0jHO7nYIeuj4qzVJRCOIjoLEVSjCW7kcLWAJPyo10/N63RACCs5Pkze3TQGk3wWnAGmp
	 ydXBTizSf318EXTlpZU/otKDAZCWsfMPuWTvj1wOwSo91jP4wV11HjgHONw3kZUkkKbSn
	 /ygkBNhQgBoiqVVK8Z09Tw3UuasiPzmUJ/x6GfANxah8fkEQLEc2bphVkIque5RaT8bNU
	 oTwSYkKzE57JwJZw4lQiZnFS9EVEdUga0JAT1ZRRTew9+GbloDbm1VJ6tH2MvlOLHs1Ww
	 XKjkNpKtves2Gr5pQPaTz3enFuj+5AiSAyvoA/6q/7NB8yQtTC5RrMGhW1ugacARNDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JMVJMq4m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25658606A31C
	for <linux-hwmon@vger.kernel.org>; Sat, 28 Nov 2026 20:59:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JMVJMq4m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9EE6A1F00893;
	Sat, 28 Nov 2026 20:59:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795899556;
	bh=RK5hEDlkYo9Wc7RnHtqxl27840NbcubmdHMwCOo4RrA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JMVJMq4m2uTQqsEZmR+ofJEdJWnCMMbEAeJzxbADhWjSMc7cLXc8EsQjxcRjzHXHc
	 GGz2Jr129vr17xIrDTubWI0x4Q5S9TDybQSGKEVZ7JN/G0BMUfD7fjSxyVCbjUE4AQ
	 BDcrUEYq7Ofu1cpTqUNp9ZWfeeEjc3WnJzL4AiGKEfrYOjJvaMeqdb76ceKZiKuI5P
	 G9Glx/WHEBpIGFn3Lj3sTPY+N8eyb+ZZOWTQFfUj70fLhlpQPoxIeu45mRiOFEzG6q
	 5ilboXQy6/liYRl5eC7+2YCMkGMmIS6Ul+XBPVQTxfXxPDH4Y/jj2EUZUw2FnCoe59
	 vWgv+frJ3Y8vw==
Message-ID: <sashiko-outbox-239034@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/2] hwmon: (nct6683) document unload behaviour, report
 fan step times
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tomasz Bojanowski" <tomasz@bojanowski.me>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261128205511.177514-1-tomasz@bojanowski.me>
References: <20261128205511.177514-1-tomasz@bojanowski.me>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 28 Nov 2026 20:59:16 +0000
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261128205511.1775=
14-1-tomasz@bojanowski.me
