describe('CW Portfolio Dev Slot APIs', () => {
  const baseUrl = 'https://cvvisitcount-get-dev-vc-cyanhaayfefdbqcx.ukwest-01.azurewebsites.net/api'

  it('GetVisitorCount returns 200', () => {
    cy.request(`${baseUrl}/GetVisitorCount`)
      .its('status')
      .should('eq', 200)
  })

  it('UpdateVisitorCount returns 200', () => {
    cy.request({
      method: 'POST',
      url: `${baseUrl}/UpdateVisitorCount`
    })
      .its('status')
      .should('eq', 200)
  })
})
